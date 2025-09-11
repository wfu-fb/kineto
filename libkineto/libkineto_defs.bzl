# Copyright (c) Meta Platforms, Inc. and affiliates.

# This source code is licensed under the BSD-style license found in the
# LICENSE file in the root directory of this source tree.

def get_libkineto_api_srcs():
    return [
        "src/ThreadUtil.cpp",
        "src/libkineto_api.cpp",
    ]

def get_libkineto_cupti_srcs(with_api = True):
    return [
        "src/CuptiActivityApi.cpp",
        "src/CuptiCallbackApi.cpp",
        "src/CuptiEventApi.cpp",
        "src/CuptiMetricApi.cpp",
        "src/CuptiRangeProfiler.cpp",
        "src/CuptiRangeProfilerApi.cpp",
        "src/CuptiRangeProfilerConfig.cpp",
        "src/CuptiNvPerfMetric.cpp",
        "src/Demangle.cpp",
        "src/EventProfiler.cpp",
        "src/EventProfilerController.cpp",
        "src/KernelRegistry.cpp",
        "src/WeakSymbols.cpp",
        "src/cupti_strings.cpp",
    ] + (get_libkineto_cpu_only_srcs(with_api))

def get_libkineto_roctracer_srcs(with_api = True):
    return [
        "src/RoctracerActivityApi.cpp",
        "src/RoctracerLogger.cpp",
    ] + (get_libkineto_cpu_only_srcs(with_api))

def get_libkineto_xpupti_srcs(with_api = True):
    return [
        "src/plugin/xpupti/XpuptiActivityApi.cpp",
        "src/plugin/xpupti/XpuptiActivityProfiler.cpp",
        "src/plugin/xpupti/XpuptiActivityHandlers.cpp",
    ] + (get_libkineto_cpu_only_srcs(with_api))

def get_libkineto_cpu_only_srcs(with_api = True):
    return [
        "src/AbstractConfig.cpp",
        "src/ApproximateClock.cpp",
        "src/CuptiActivityProfiler.cpp",
        "src/ActivityProfilerController.cpp",
        "src/ActivityProfilerProxy.cpp",
        "src/ActivityType.cpp",
        "src/Config.cpp",
        "src/ConfigLoader.cpp",
        "src/CuptiActivityApi.cpp",
        "src/DaemonConfigLoader.cpp",
        "src/Demangle.cpp",
        "src/DeviceProperties.cpp",
        "src/DeviceUtil.cpp",
        "src/GenericTraceActivity.cpp",
        "src/ILoggerObserver.cpp",
        "src/IpcFabricConfigClient.cpp",
        "src/Logger.cpp",
        "src/LoggingAPI.cpp",
        "src/init.cpp",
        "src/output_csv.cpp",
        "src/output_json.cpp",
    ] + (get_libkineto_api_srcs() if with_api else [])

def get_libkineto_public_headers():
    return [
        "include/AbstractConfig.h",
        "include/ActivityProfilerInterface.h",
        "include/ActivityTraceInterface.h",
        "include/ActivityType.h",
        "include/Config.h",
        "include/ClientInterface.h",
        "include/GenericTraceActivity.h",
        "include/IActivityProfiler.h",
        "include/ILoggerObserver.h",
        "include/ITraceActivity.h",
        "include/LoggingAPI.h",
        "include/TraceSpan.h",
        "include/ThreadUtil.h",
        "include/libkineto.h",
        "include/time_since_epoch.h",
        "include/output_base.h",
        # wenyin hack
        "src/ActivityBuffers.h",
        "src/CuptiActivityProfiler.h",
        "src/DaemonConfigLoader.h",
        "src/Logger.h",
        "src/ActivityLoggerFactory.h",
        "src/CuptiCallbackApi.h",
        "src/Demangle.h",
        "src/output_csv.h",
        "src/ActivityProfilerController.h",
        "src/CuptiCallbackApiMock.h",
        "src/DeviceProperties.h",
        "src/output_json.h",
        "src/ActivityProfilerProxy.h",
        "src/CuptiEventApi.h",
        "src/DeviceUtil.h",
        "src/output_membuf.h",
        "src/ActivityTrace.h",
        "src/CuptiMetricApi.h",
        "src/EventProfilerController.h",
        "src/RoctracerActivityApi.h",
        "src/ApproximateClock.h",
        "src/CuptiNvPerfMetric.h",
        "src/EventProfiler.h",
        "src/RoctracerActivity.h",
        "src/ConfigLoader.h",
        "src/CuptiRangeProfilerApi.h",
        "src/InvariantViolations.h",
        "src/RoctracerActivity_inl.h",
        "src/CuptiActivityApi.h",
        "src/CuptiRangeProfilerConfig.h",
        "src/IpcFabricConfigClient.h",
        "src/RoctracerLogger.h",
        "src/CuptiActivityBuffer.h",
        "src/CuptiRangeProfiler.h",
        "src/KernelRegistry.h",
        "src/SampleListener.h",
        "src/CuptiActivity.h",
        "src/cupti_strings.h",
        "src/LoggerCollector.h",
        "src/ScopeExit.h",
    ]

# kineto code should be updated to not have to
# suppress these warnings.
KINETO_COMPILER_FLAGS = [
    "-fexceptions",
    "-Wno-deprecated-declarations",
    "-Wno-unused-function",
    "-Wno-unused-private-field",
]
