From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-npu-driver
Date: Sun, 17 Nov 2024 10:16:42 +0000
Message-ID: <348739.c2481149576@nixpkgs.nixlore.dev>
In-Reply-To: <348739@nixpkgs.nixlore.dev>
References: <348739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348739#issuecomment-2481149576
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, I've fixed weird openvino stdenv and the rest of the puzzle started working
```
root@nixos:~/ > LD_LIBRARY_PATH=/nix/var/nix/profiles/system/sw/lib/ python -c 'import openvino as ov;import openvino.properties as props;core = ov.Core();print(core.get_property("NPU", props.device.full_name))'
Intel(R) AI Boost
```
```
AVAILABLE_DEVICES               : ['3720']
CACHE_DIR                       :
COMPILATION_NUM_THREADS         : 22
DEVICE_ARCHITECTURE             : 3720
DEVICE_GOPS                     : {<Type: 'float16'>: 0.0, <Type: 'float32'>: 0.0, <Type: 'int8_t'>: 0.0, <Type: 'uint8_t'>: 0.0}
DEVICE_ID                       :
DEVICE_PCI_INFO                 : {domain: 0 bus: 0 device: 0xb function: 0}
DEVICE_TYPE                     : Type.INTEGRATED
DEVICE_UUID                     : 80d1d11eb73811eab3de0242ac130004
ENABLE_CPU_PINNING              : False
EXECUTION_DEVICES               : NPU
EXECUTION_MODE_HINT             : ExecutionMode.PERFORMANCE
FULL_DEVICE_NAME                : Intel(R) AI Boost
INFERENCE_PRECISION_HINT        : <Type: 'float16'>
LOG_LEVEL                       : Level.ERR
MODEL_PRIORITY                  : Priority.MEDIUM
NPU_BYPASS_UMD_CACHING          : False
NPU_COMPILATION_MODE_PARAMS     :
NPU_DEVICE_ALLOC_MEM_SIZE       : 0
NPU_DEVICE_TOTAL_MEM_SIZE       : 33138380800
NPU_DRIVER_VERSION              : 315532800
NPU_MAX_TILES                   : 2
NPU_TILES                       : -1
NPU_TURBO                       : False
NUM_STREAMS                     : 1
OPTIMAL_NUMBER_OF_INFER_REQUESTS: 1
OPTIMIZATION_CAPABILITIES       : ['FP16', 'INT8', 'EXPORT_IMPORT']
PERFORMANCE_HINT                : PerformanceMode.LATENCY
PERFORMANCE_HINT_NUM_REQUESTS   : 1
PERF_COUNT                      : False
RANGE_FOR_ASYNC_INFER_REQUESTS  : (1, 10, 1)
RANGE_FOR_STREAMS               : (1, 4)
WORKLOAD_TYPE                   : WorkloadType.DEFAULT
```
yet having same issues with umd-tests
```
[ RUN      ] GraphApi.GetNativeBinaryUsingMemcpy
/build/source/validation/umd-test/test_graph.cpp:70: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetNativeBinaryUsingMemcpy (0 ms)
[ RUN      ] GraphApi.GetNativeBinaryWithoutMemcpy
/build/source/validation/umd-test/test_graph.cpp:85: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetNativeBinaryWithoutMemcpy (0 ms)
[ RUN      ] GraphApi.AppendGraphInitAndExecuteReturnsCorrectError
/build/source/validation/umd-test/test_graph.cpp:97: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.AppendGraphInitAndExecuteReturnsCorrectError (0 ms)
[ RUN      ] GraphApi.SetArgumentPropertiesReturnsCorrectError
/build/source/validation/umd-test/test_graph.cpp:113: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.SetArgumentPropertiesReturnsCorrectError (0 ms)
[ RUN      ] GraphApi.GetArgumentPropertiesReturnsCorrectProperties
/build/source/validation/umd-test/test_graph.cpp:131: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetArgumentPropertiesReturnsCorrectProperties (0 ms)
[ RUN      ] GraphApi.GetProperties2
/build/source/validation/umd-test/test_graph.cpp:177: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetProperties2 (0 ms)
[----------] 8 tests from GraphApi (2 ms total)

[----------] 5 tests from CommandGraphLongThreaded
[ RUN      ] CommandGraphLongThreaded.RunInferenceUseCommandQueueSynchronize/add_abc_2_Threads
zsh: segmentation fault (core dumped)  LD_LIBRARY_PATH=/nix/var/nix/profiles/system/sw/lib npu-umd-test
```
