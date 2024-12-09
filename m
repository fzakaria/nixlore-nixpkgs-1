From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 13:27:01 +0000
Message-ID: <360893.c2527954640@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2527954640
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, this doesn't seem to be particularly consistent. Running the simple example from the gist above for example, `Linking: oclc_abi_version_500_lib.bc` shows up in the COMGR debug, but not in the acpp debug, and `*_isa_*` doesn't show up at all. In the test suite, both show up in both, however the COMGR debug one only shows linking once (I assume that's intended behaviour). It talks about linking `oclc_abi_version_500_lib.bc`, but the acpp debug talks about version 400.

Afaict though, there's no obvious error message however

  Here is the simple examples logs for reference
Ran with `AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 ACPP_DEBUG_LEVEL=3`

  ```
  [AdaptiveCpp Info] kernel_cache: Registering kernel ZZ11double_testvENK3$_0clERN7hipsycl4sycl7handlerEEUlNS1_2idILi1EEEE_
  [AdaptiveCpp Info] hcf_cache: Registering HCF object 15335113193185923413...
  [AdaptiveCpp Info] hcf_cache: Registering kernel info for kernel _Z18__acpp_sscp_kernelIN7hipsycl4glue15__sscp_dispatch18basic_parallel_forIZZ11double_testvENK3$_0clERNS0_4sycl7handlerEEUlNS5_2idILi1EEEE_Li1EEEEvRKT_ from HCF object 15335113193185923413
  [AdaptiveCpp Info]   kernel_info: hcf object id = 15335113193185923413
  [AdaptiveCpp Info]   kernel_info: parameter 0: offset = 0 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 1: offset = 8 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 2: offset = 16 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 3: offset = 24 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 4: offset = 32 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 5: offset = 40 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 6: offset = 48 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 7: offset = 56 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 8: offset = 64 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 9: offset = 72 size = 8 original index = 0
  [AdaptiveCpp Info] hcf_cache: Registering kernel info for kernel _Z18__acpp_sscp_kernelIN7hipsycl4glue15__sscp_dispatch25basic_parallel_for_offsetIZZ11double_testvENK3$_0clERNS0_4sycl7handlerEEUlNS5_2idILi1EEEE_Li1EEEEvRKT_ from HCF object 15335113193185923413
  [AdaptiveCpp Info]   kernel_info: hcf object id = 15335113193185923413
  [AdaptiveCpp Info]   kernel_info: parameter 0: offset = 0 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 1: offset = 8 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 2: offset = 16 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 3: offset = 24 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 4: offset = 32 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 5: offset = 40 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 6: offset = 48 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 7: offset = 56 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 8: offset = 64 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 9: offset = 72 size = 8 original index = 0
  [AdaptiveCpp Info]   kernel_info: parameter 10: offset = 80 size = 8 original index = 0
  [AdaptiveCpp Info] hcf_cache: Registering image info for image llvm-ir.global from HCF object 15335113193185923413
  [AdaptiveCpp Info] backend_loader: Searching path for backend libs: '"/nix/store/h7pqp5h2wyc9giaxa43wvj3x8q99xzh4-adaptivecpp-24.06.0/bin/../lib/hipSYCL"'
  [AdaptiveCpp Info] backend_loader: Successfully opened plugin: "/nix/store/h7pqp5h2wyc9giaxa43wvj3x8q99xzh4-adaptivecpp-24.06.0/bin/../lib/hipSYCL/librt-backend-hip.so" for backend 'hip'
  [AdaptiveCpp Info] backend_loader: Successfully opened plugin: "/nix/store/h7pqp5h2wyc9giaxa43wvj3x8q99xzh4-adaptivecpp-24.06.0/bin/../lib/hipSYCL/librt-backend-omp.so" for backend 'omp'
  [AdaptiveCpp Info] Registering backend: 'hip'...
  [AdaptiveCpp Info] Registering backend: 'omp'...
  [AdaptiveCpp Info] Discovered devices from backend 'HIP': 
  [AdaptiveCpp Info]   device 0: 
  [AdaptiveCpp Info]     vendor: AMD
  [AdaptiveCpp Info]     name: AMD Radeon RX 6800
  [AdaptiveCpp Info] Discovered devices from backend 'OpenMP': 
  [AdaptiveCpp Info]   device 0: 
  [AdaptiveCpp Info]     vendor: the hipSYCL project
  [AdaptiveCpp Info]     name: hipSYCL OpenMP host device
  [AdaptiveCpp Info] dag_manager: DAG manager is alive!
  [AdaptiveCpp Info] runtime: ******* rt launch initiated ********
  [AdaptiveCpp Info] queue: Constructed queue with node group id 1
  Running on AMD Radeon RX 6800
  [AdaptiveCpp Info] data_region: constructed with page table dimensions 1 1 1
  [AdaptiveCpp Info] data_region: constructed with page table dimensions 1 1 1
  [AdaptiveCpp Info] data_region: constructed with page table dimensions 1 1 1
  [AdaptiveCpp Info] dag_manager: Checking DAG flush opportunity...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Preparing submission of writeback...
  [AdaptiveCpp Info] dag_manager: Checking DAG flush opportunity...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Waiting for operations to complete...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: dag node is registered as user but not marked as submitted, performing emergency DAG flush.
  [AdaptiveCpp Info] dag_manager: Submitting asynchronous flush...
  [AdaptiveCpp Info] dag_builder: DAG contains operations: 
  [AdaptiveCpp Info] 0. kernel: ZZ11double_testvENK3$_0clERN7hipsycl4sycl7handlerEEUlNS1_2idILi1EEEE_
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf5c8600
  [AdaptiveCpp Info]     --> requires node @0x5641bf4d6240 MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info]     --> requires node @0x5641bf5c8160 MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info]     --> requires node @0x5641bf5c83a0 MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info] 1. MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf5c88e0
  [AdaptiveCpp Info]     --> requires node @0x5641bf5c8600 kernel: ZZ11double_testvENK3$_0clERN7hipsycl4sycl7handlerEEUlNS1_2idILi1EEEE_
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info] 2. MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf4d6240
  [AdaptiveCpp Info] 3. MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf5c8160
  [AdaptiveCpp Info] 4. MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf5c83a0
  [AdaptiveCpp Info] dag_manager: waiting for async worker...
  [AdaptiveCpp Info] dag_manager [async]: Flushing!
  [AdaptiveCpp Info] dag_manager [async]: Releasing dead users of data region 0x5641bf5c7a60
  [AdaptiveCpp Info] dag_manager [async]: Releasing dead users of data region 0x5641bf5c7c70
  [AdaptiveCpp Info] dag_manager [async]: Releasing dead users of data region 0x5641bf5c7e80
  [AdaptiveCpp Info] dag_manager [async]: Submitting node to scheduler!
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8 to 0x7fc21f200000
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_ADD_PRECOMPILED_HEADERS
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options: "-O3" "-cl-kernel-arg-info" "-D__OPENCL_VERSION__=200" "-D__IMAGE_SUPPORT__=1" "-Xclang" "-cl-ext=+cl_khr_fp64,+cl_khr_global_int32_base_atomics,+cl_khr_global_int32_extended_atomics,+cl_khr_local_int32_base_atomics,+cl_khr_local_int32_extended_atomics,+cl_khr_int64_base_atomics,+cl_khr_int64_extended_atomics,+cl_khr_3d_image_writes,+cl_khr_byte_addressable_store,+cl_khr_fp16,+cl_khr_gl_sharing,+cl_amd_device_attribute_query,+cl_amd_media_ops,+cl_amd_media_ops2,+cl_khr_image2d_from_buffer,+cl_khr_subgroups,+cl_amd_copy_buffer_p2p,+cl_amd_assembly_program" "-mllvm" "-amdgpu-prelink" "-mcode-object-version=5"
                  Path: 
              Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
          ReturnStatus: AMD_COMGR_STATUS_SUCCESS
  
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_COMPILE_SOURCE_TO_BC
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options: "-O3" "-cl-kernel-arg-info" "-D__OPENCL_VERSION__=200" "-D__IMAGE_SUPPORT__=1" "-Xclang" "-cl-ext=+cl_khr_fp64,+cl_khr_global_int32_base_atomics,+cl_khr_global_int32_extended_atomics,+cl_khr_local_int32_base_atomics,+cl_khr_local_int32_extended_atomics,+cl_khr_int64_base_atomics,+cl_khr_int64_extended_atomics,+cl_khr_3d_image_writes,+cl_khr_byte_addressable_store,+cl_khr_fp16,+cl_khr_gl_sharing,+cl_amd_device_attribute_query,+cl_amd_media_ops,+cl_amd_media_ops2,+cl_khr_image2d_from_buffer,+cl_khr_subgroups,+cl_amd_copy_buffer_p2p,+cl_amd_assembly_program" "-mllvm" "-amdgpu-prelink" "-mcode-object-version=5"
                  Path: 
              Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
      Compilation Args:  "-target" "amdgcn-amd-amdhsa" "-mcpu=gfx1030" "-I" "/tmp/comgr-83fc8e/include" "-include-pch" "/tmp/comgr-83fc8e/include/opencl1.2-c.pch" "-Xclang" "-fno-validate-pch" "-x" "cl" "-std=cl1.2" "-cl-no-stdinc" "-c" "-emit-llvm" "-O3" "-cl-kernel-arg-info" "-D__OPENCL_VERSION__=200" "-D__IMAGE_SUPPORT__=1" "-Xclang" "-cl-ext=+cl_khr_fp64,+cl_khr_global_int32_base_atomics,+cl_khr_global_int32_extended_atomics,+cl_khr_local_int32_base_atomics,+cl_khr_local_int32_extended_atomics,+cl_khr_int64_base_atomics,+cl_khr_int64_extended_atomics,+cl_khr_3d_image_writes,+cl_khr_byte_addressable_store,+cl_khr_fp16,+cl_khr_gl_sharing,+cl_amd_device_attribute_query,+cl_amd_media_ops,+cl_amd_media_ops2,+cl_khr_image2d_from_buffer,+cl_khr_subgroups,+cl_amd_copy_buffer_p2p,+cl_amd_assembly_program" "-mllvm" "-amdgpu-prelink" "-mcode-object-version=5" "-nogpulib" "/tmp/comgr-83fc8e/input/CompileSource" "-o" "/tmp/comgr-83fc8e/output/CompileSource.bc"
       Driver Job Args: clang "-cc1" "-mcode-object-version=5" "-mllvm" "--amdhsa-code-object-version=5" "-triple" "amdgcn-amd-amdhsa" "-emit-llvm-bc" "-emit-llvm-uselists" "-clear-ast-before-backend" "-disable-llvm-verifier" "-discard-value-names" "-main-file-name" "CompileSource" "-mrelocation-model" "pic" "-pic-level" "2" "-fhalf-no-semantic-interposition" "-mframe-pointer=none" "-ffp-contract=on" "-fno-rounding-math" "-mconstructor-aliases" "-fvisibility=hidden" "-fapply-global-visibility-to-externs" "-target-cpu" "gfx1030" "-debugger-tuning=gdb" "-resource-dir" "lib/clang/17.0.0" "-c-isystem" "include/gpu-none-llvm" "-include-pch" "/tmp/comgr-83fc8e/include/opencl1.2-c.pch" "-I" "/tmp/comgr-83fc8e/include" "-D" "__OPENCL_VERSION__=200" "-D" "__IMAGE_SUPPORT__=1" "-O3" "-std=cl1.2" "-fdebug-compilation-dir=/home/blenderfreaky/src/stuff/nixpkgs" "-ferror-limit" "19" "-cl-kernel-arg-info" "-nogpulib" "-fno-threadsafe-statics" "-fcolor-diagnostics" "-vectorize-loops" "-vectorize-slp" "-fno-validate-pch" "-cl-ext=+cl_khr_fp64,+cl_khr_global_int32_base_atomics,+cl_khr_global_int32_extended_atomics,+cl_khr_local_int32_base_atomics,+cl_khr_local_int32_extended_atomics,+cl_khr_int64_base_atomics,+cl_khr_int64_extended_atomics,+cl_khr_3d_image_writes,+cl_khr_byte_addressable_store,+cl_khr_fp16,+cl_khr_gl_sharing,+cl_amd_device_attribute_query,+cl_amd_media_ops,+cl_amd_media_ops2,+cl_khr_image2d_from_buffer,+cl_khr_subgroups,+cl_amd_copy_buffer_p2p,+cl_amd_assembly_program" "-mllvm" "-amdgpu-prelink" "-faddrsig" "-o" "/tmp/comgr-83fc8e/output/CompileSource.bc" "-x" "cl" "/tmp/comgr-83fc8e/input/CompileSource"
          ReturnStatus: AMD_COMGR_STATUS_SUCCESS
  
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_ADD_DEVICE_LIBRARIES
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options: "code_object_v5"
                  Path: 
              Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
          ReturnStatus: AMD_COMGR_STATUS_SUCCESS
  
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_LINK_BC_TO_BC
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options: "code_object_v5"
                  Path: 
              Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
               Linking: LLVM Binary
               Linking: opencl_lib.bc
               Linking: ocml_lib.bc
               Linking: ockl_lib.bc
               Linking: oclc_isa_version_1030.bc
               Linking: oclc_correctly_rounded_sqrt_off_lib.bc
               Linking: oclc_daz_opt_off_lib.bc
               Linking: oclc_finite_only_off_lib.bc
               Linking: oclc_unsafe_math_off_lib.bc
               Linking: oclc_wavefrontsize64_off_lib.bc
               Linking: oclc_abi_version_500_lib.bc
          ReturnStatus: AMD_COMGR_STATUS_SUCCESS
  
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_CODEGEN_BC_TO_RELOCATABLE
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options: "-O3" "-cl-kernel-arg-info" "-mllvm" "-amdgpu-internalize-symbols" "-mcode-object-version=5"
                  Path: 
              Language: AMD_COMGR_LANGUAGE_NONE
      Compilation Args:  "-target" "amdgcn-amd-amdhsa" "-mcpu=gfx1030" "-c" "-mllvm" "-amdgpu-internalize-symbols" "-O3" "-cl-kernel-arg-info" "-mllvm" "-amdgpu-internalize-symbols" "-mcode-object-version=5" "-nogpulib" "/tmp/comgr-906c83/input/linked.bc" "-o" "/tmp/comgr-906c83/output/linked.bc.o"
       Driver Job Args: clang "-cc1" "-mcode-object-version=5" "-mllvm" "--amdhsa-code-object-version=5" "-triple" "amdgcn-amd-amdhsa" "-emit-obj" "-clear-ast-before-backend" "-disable-llvm-verifier" "-discard-value-names" "-main-file-name" "linked.bc" "-mrelocation-model" "pic" "-pic-level" "2" "-fhalf-no-semantic-interposition" "-mframe-pointer=none" "-ffp-contract=on" "-fno-rounding-math" "-mconstructor-aliases" "-fvisibility=hidden" "-fapply-global-visibility-to-externs" "-target-cpu" "gfx1030" "-debugger-tuning=gdb" "-resource-dir" "lib/clang/17.0.0" "-O3" "-fdebug-compilation-dir=/home/blenderfreaky/src/stuff/nixpkgs" "-ferror-limit" "19" "-cl-kernel-arg-info" "-nogpulib" "-fcolor-diagnostics" "-vectorize-loops" "-vectorize-slp" "-mllvm" "-amdgpu-internalize-symbols" "-mllvm" "-amdgpu-internalize-symbols" "-faddrsig" "-o" "/tmp/comgr-906c83/output/linked.bc.o" "-x" "ir" "/tmp/comgr-906c83/input/linked.bc"
          ReturnStatus: AMD_COMGR_STATUS_SUCCESS
  
  amd_comgr_do_action:
            ActionKind: AMD_COMGR_ACTION_LINK_RELOCATABLE_TO_EXECUTABLE
               IsaName: amdgcn-amd-amdhsa--gfx1030
               Options:
                  Path: 
              Language: AMD_COMGR_LANGUAGE_NONE
      Compilation Args:  "-target" "amdgcn-amd-amdhsa" "-mcpu=gfx1030" "/tmp/comgr-39e89c/input/linked.bc.o" "-o" "/tmp/comgr-39e89c/output/a.so"
       Driver Job Args: lld "/tmp/comgr-39e89c/input/linked.bc.o" "--no-undefined" "-shared" "-o" "/tmp/comgr-39e89c/output/a.so"
  [AdaptiveCpp Info] multi_queue_executor: Spawned for backend HIP with configuration: 
  [AdaptiveCpp Info]   device 0: 
  [AdaptiveCpp Info]     memcpy lane: 0
  [AdaptiveCpp Info]     memcpy lane: 1
  [AdaptiveCpp Info]     kernel lane: 2
  [AdaptiveCpp Info]     kernel lane: 3
  [AdaptiveCpp Info] multi_queue_executor: Processing node 0x5641bf4d6240 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] multi_queue_executor: Dispatching to lane 0: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] inorder_executor: Processing node 0x5641bf4d6240 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] inorder_executor: Dispatching to lane 0x7fc2180020f0: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8 to 0x7fc21f202000
  [AdaptiveCpp Info] multi_queue_executor: Processing node 0x5641bf5c8160 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] multi_queue_executor: Dispatching to lane 1: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] inorder_executor: Processing node 0x5641bf5c8160 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] inorder_executor: Dispatching to lane 0x7fc218425f70: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8 to 0x7fc21f204000
  [AdaptiveCpp Info] multi_queue_executor: Processing node 0x5641bf5c83a0 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] multi_queue_executor: Dispatching to lane 0: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] inorder_executor: Processing node 0x5641bf5c83a0 with 0 non-virtual requirement(s) and 0 direct requirement(s).
  [AdaptiveCpp Info] inorder_executor: Dispatching to lane 0x7fc2180020f0: Memcpy: CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] multi_queue_executor: Processing node 0x5641bf5c8600 with 3 non-virtual requirement(s) and 3 direct requirement(s).
  [AdaptiveCpp Info] multi_queue_executor: Dispatching to lane 2: kernel: ZZ11double_testvENK3$_0clERN7hipsycl4sycl7handlerEEUlNS1_2idILi1EEEE_
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info] inorder_executor: Processing node 0x5641bf5c8600 with 3 non-virtual requirement(s) and 3 direct requirement(s).
  [AdaptiveCpp Info]  --> Synchronizes with other queue for node: 0x5641bf4d6240
  [AdaptiveCpp Info]   --> (Skipping unnecessary synchronization; another requirement follows in the same inorder queue)
  [AdaptiveCpp Info]  --> Synchronizes with other queue for node: 0x5641bf5c8160
  [AdaptiveCpp Info]  --> Synchronizes with other queue for node: 0x5641bf5c83a0
  [AdaptiveCpp Info] inorder_executor: Dispatching to lane 0x7fc21869eb40: kernel: ZZ11double_testvENK3$_0clERN7hipsycl4sycl7handlerEEUlNS1_2idILi1EEEE_
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: R device {0, 0, 0}+{1, 1, 1024} #8
     MEM_REQ: RW device {0, 0, 0}+{1, 1, 1024} #8
  [AdaptiveCpp Info] buffer_memory_requirement: Attempting to initialize embedded pointers for requirement 0x5641bf5c8010
  [AdaptiveCpp Info] Identified embedded pointer with uid 13635687135095732756-78982385135476617 in kernel blob, setting to 0x7fc21f200000
  [AdaptiveCpp Info] buffer_memory_requirement: Attempting to initialize embedded pointers for requirement 0x5641bf5c80b0
  [AdaptiveCpp Info] Identified embedded pointer with uid 15797494121560342401-439162604930412937 in kernel blob, setting to 0x7fc21f202000
  [AdaptiveCpp Info] buffer_memory_requirement: Attempting to initialize embedded pointers for requirement 0x5641bf5c82f0
  [AdaptiveCpp Info] Identified embedded pointer with uid 8879812261484428978-11824364715927372937 in kernel blob, setting to 0x7fc21f204000
  [AdaptiveCpp Info] LLVMToBackend: Using build option: amdgpu-target-device=gfx1030
  [AdaptiveCpp Info] LLVMToBackend: Using build option: known-group-size-x=128
  [AdaptiveCpp Info] LLVMToBackend: Using build option: known-group-size-y=1
  [AdaptiveCpp Info] LLVMToBackend: Using build option: known-group-size-z=1
  [AdaptiveCpp Info] LLVMToBackend: Using build option: known-local-mem-size=0
  [AdaptiveCpp Info] LLVMToBackend: Using build flag: global-sizes-fit-in-int
  [AdaptiveCpp Info] LLVMToBackend: Preparing backend flavoring...
  [AdaptiveCpp Info] LLVMToBackend: Attempting to link against 0 external bitcode modules to resolve 0 symbols
  [AdaptiveCpp Info] LLVMToBackend: Applying specializations and S2 IR constants...
  [AdaptiveCpp Info] LLVMToBackend: Processing specialization 26__acpp_sscp_s2_ir_constantIL_ZN7hipsycl4sycl3jitL15current_backendEEiE
  [AdaptiveCpp Info] LLVMToBackend: Optimizing branches post S2 IR constant application...
  [AdaptiveCpp Info] LLVMToBackend: Reoutlining kernels...
  [AdaptiveCpp Info] LLVMToBackend: Adding backend-specific flavor to IR...
  [AdaptiveCpp Info] LLVMToAmdgpu: Setting up kernel _Z18__acpp_sscp_kernelIN7hipsycl4glue15__sscp_dispatch18basic_parallel_forIZZ11double_testvENK3$_0clERNS0_4sycl7handlerEEUlNS5_2idILi1EEEE_Li1EEEEvRKT_
  [AdaptiveCpp Info] LLVMToBackend: Linking with bitcode file: /nix/store/h7pqp5h2wyc9giaxa43wvj3x8q99xzh4-adaptivecpp-24.06.0/bin/../lib/hipSYCL/bitcode/libkernel-sscp-amdgpu-amdhsa-full.bc
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Info] AddressSpaceInferencePass: Found alloca in address space 0 when it should be in AS 5, fixing.
  [AdaptiveCpp Inf[AdaptiveCpp Info] kernel_cache: Cache MISS for id 8862471291175581522.12052157848132275340
  [AdaptiveCpp Error] from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
  0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.
  
  [AdaptiveCpp Error] from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
  [AdaptiveCpp Info] dag_manager [async]: Submitting node to scheduler!
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 to 0x5641bf3fe4d0
  [AdaptiveCpp Info] multi_queue_executor: Processing node 0x5641bf5c88e0 with 0 non-virtual requirement(s) and 1 direct requirement(s).
  [AdaptiveCpp Info] multi_queue_executor: Dispatching to lane 1: Memcpy: ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] inorder_executor: Processing node 0x5641bf5c88e0 with 0 non-virtual requirement(s) and 1 direct requirement(s).
  [AdaptiveCpp Info] inorder_executor: Dispatching to lane 0x7fc218425f70: Memcpy: ROCm-Device0 #8 {0, 0, 0}+{1, 1, 1024}-->CPU-Device0 #8 {0, 0, 0}+{1, 1, 1024}{1, 1, 1024}
  [AdaptiveCpp Info] dag_manager [async]: DAG flush complete.
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Preparing submission of writeback...
  [AdaptiveCpp Info] dag_manager: Checking DAG flush opportunity...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Waiting for operations to complete...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: dag node is registered as user but not marked as submitted, performing emergency DAG flush.
  [AdaptiveCpp Info] dag_manager: Submitting asynchronous flush...
  [AdaptiveCpp Info] dag_builder: DAG contains operations: 
  [AdaptiveCpp Info] 0. MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf4116e0
  [AdaptiveCpp Info] dag_manager: waiting for async worker...
  [AdaptiveCpp Info] dag_manager [async]: Flushing!
  [AdaptiveCpp Info] dag_manager [async]: Submitting node to scheduler!
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 to 0x5641bf412cf0
  [AdaptiveCpp Info] dag_manager [async]: DAG flush complete.
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Preparing submission of writeback...
  [AdaptiveCpp Info] data_region::~data_region: Freeing allocation 0x7fc21f202000
  [AdaptiveCpp Info] dag_manager: Checking DAG flush opportunity...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: Waiting for operations to complete...
  [AdaptiveCpp Info] buffer_impl::~buffer_impl: dag node is registered as user but not marked as submitted, performing emergency DAG flush.
  [AdaptiveCpp Info] dag_manager: Submitting asynchronous flush...
  [AdaptiveCpp Info] dag_builder: DAG contains operations: 
  [AdaptiveCpp Info] 0. MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 @node 0x5641bf411920
  [AdaptiveCpp Info] dag_manager: waiting for async worker...
  [AdaptiveCpp Info] data_region::~data_region: Freeing allocation 0x7fc21f204000
  [AdaptiveCpp Info] dag_manager [async]: Flushing!
  [AdaptiveCpp Info] dag_manager [async]: Submitting node to scheduler!
  [AdaptiveCpp Info] dag_direct_scheduler: Setting device data pointer of requirement node MEM_REQ: R host_buffer {0, 0, 0}+{1, 1, 1024} #8 to 0x5641bf401500
  [AdaptiveCpp Info] dag_manager [async]: DAG flush complete.
  0
  ============== hipSYCL error report ============== 
  hipSYCL has caught the following unhandled asynchronous errors: 
  
     0. from /build/source/include/hipSYCL/glue/llvm-sscp/jit.hpp:297 @ compile(): jit::compile: Encountered errors:
  0: LLVMToAmdgpu: hiprtcLinkComplete() failed. Setting the environment variables AMD_COMGR_SAVE_TEMPS=1 AMD_COMGR_REDIRECT_LOGS=stdout AMD_COMGR_EMIT_VERBOSE_LOGS=1 might reveal more information.
  
     1. from /build/source/src/runtime/hip/hip_queue.cpp:692 @ submit_sscp_kernel_from_code_object(): hip_queue: Code object construction failed
  The application will now be terminated.
  ```
