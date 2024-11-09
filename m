From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-npu-driver
Date: Sat, 09 Nov 2024 16:35:22 +0000
Message-ID: <348739.c2466277697@nixpkgs.nixlore.dev>
In-Reply-To: <348739@nixpkgs.nixlore.dev>
References: <348739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348739#issuecomment-2466277697
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey there, I managed to make it work on a fresh Intel Ultra 7 155H (thinkpad X1 12Gen)

the package. It still uses some vendored static dependencies, others are linked to the ones from nixpkgs
```nix
{ pkgs, ... }:
let
  # maintainers seem to be already on the update of level-zero, this is the patch that makes it the driver compile
  update-npu-ext-patch = pkgs.fetchpatch {
    name = "update-npu-ext-patch";
    url = "https://github.com/intel/level-zero-npu-extensions/commit/110f48ee8eda22d8b40daeeecdbbed0fc3b08f8b.patch";
    hash = "sha256-Wx1Qy3ZSN37pFq4hOeiVthVXn9TTkJXwEEU9gqTz1qo=";
    stripLen = 1;
    extraPrefix = "third_party/level-zero-npu-extensions/";
  };
in
pkgs.stdenv.mkDerivation {
  pname = "linux-npu-driver";
  version = "1.10.0";

  src = pkgs.fetchFromGitHub {
    fetchSubmodules = true;
    fetchLFS = true;
    owner = "intel";
    repo = "linux-npu-driver";
    rev = "v1.10.0";
    hash = "sha256-/WVj7k6v52Kp1mNU8n2mrql27fo9jVoEYja3zBowITk=";
  };
  outputs = [ "out" "firmware" ];
  patches = [ update-npu-ext-patch ];
  postPatch = ''
    rm -rf third_party/level-zero
    rm third_party/cmake/level-zero.cmake
    rm third_party/cmake/FindLevelZero.cmake
    substituteInPlace third_party/CMakeLists.txt \
      --replace-fail "include(cmake/level-zero.cmake)" ""
    substituteInPlace firmware/CMakeLists.txt \
      --replace-fail "DESTINATION /lib/firmware/updates/intel/vpu/" \
      "DESTINATION $firmware/lib/firmware/intel/vpu/"
    substituteInPlace third_party/level-zero-npu-extensions/ze_graph_ext.h \
      --replace-fail "#include \"ze_api.h\"" "#include <level_zero/ze_api.h>"
    substituteInPlace umd/level_zero_driver/core/source/cmdlist/cmdlist.cpp \
      --replace-fail "ZE_STRUCTURE_TYPE_MUTABLE_GRAPH_ARGUMENT_EXP_DESC" "ZE_STRUCTURE_TYPE_MUTABLE_GRAPH_ARGUMENT_EXP_DESC_DEPRECATED"
  '';
  nativeBuildInputs = [ pkgs.cmake ];
  buildInputs = with pkgs; [
    udev
    boost
    openssl
    level-zero
  ];
  # Optionally provide a meta section for metadata
  meta = {
    description = "Intel® NPU (Neural Processing Unit) Driver";
    homepage = "https://github.com/intel/linux-npu-driver";
    license = pkgs.lib.licenses.mit;
  };
}

```
and ofc the module to add to nixos configuration
```nix
  boot.extraModulePackages = [
    intel-npu-driver
  ];
  hardware.firmware = [
    intel-npu-driver.firmware
  ];
```
reads from dmesg
```log
[  +0.000032] intel_vpu 0000:00:0b.0: enabling device (0000 -> 0002)
[  +0.001685] intel_vpu 0000:00:0b.0: [drm] Firmware: intel/vpu/vpu_37xx_v0.0.bin, version: 20241025*MTL_CLIENT_SILICON-release*1830*ci_tag_ud202444_vpu_rc_20241025_1830*ae072b315bc
[  +0.014404] [drm] Initialized intel_vpu 1.0.0 for 0000:00:0b.0 on minor 0
```
After applying patches I ran the test from the repo. All tests pass except some
```
/build/source/validation/umd-test/test_graph.cpp:70: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetNativeBinaryUsingMemcpy (0 ms)
[ RUN      ] GraphApi.GetNativeBinaryWithoutMemcpy
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x1285edb0, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
/build/source/validation/umd-test/test_graph.cpp:85: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetNativeBinaryWithoutMemcpy (0 ms)
[ RUN      ] GraphApi.AppendGraphInitAndExecuteReturnsCorrectError
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x1285edb0, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
/build/source/validation/umd-test/test_graph.cpp:97: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.AppendGraphInitAndExecuteReturnsCorrectError (0 ms)
[ RUN      ] GraphApi.SetArgumentPropertiesReturnsCorrectError
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x1285edb0, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
/build/source/validation/umd-test/test_graph.cpp:113: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.SetArgumentPropertiesReturnsCorrectError (0 ms)
[ RUN      ] GraphApi.GetArgumentPropertiesReturnsCorrectProperties
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x1285edb0, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
/build/source/validation/umd-test/test_graph.cpp:131: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetArgumentPropertiesReturnsCorrectProperties (0 ms)
[ RUN      ] GraphApi.GetProperties2
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x1285edb0, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
/build/source/validation/umd-test/test_graph.cpp:177: Failure
Expected: (graph) != (nullptr), actual: (nullptr) vs (nullptr)

[  FAILED  ] GraphApi.GetProperties2 (0 ms)
[----------] 8 tests from GraphApi (2 ms total)

[----------] 5 tests from CommandGraphLongThreaded
[ RUN      ] CommandGraphLongThreaded.RunInferenceUseCommandQueueSynchronize/add_abc_2_Threads
NPU_LOG: [DEVICE][vpu_device_context.cpp:34] VPUDeviceContext is created
NPU_LOG: [CMDQUEUE][cmdqueue.cpp:87] CommandQueue created - 0x12822630
NPU_LOG: [CMDLIST][cmdlist.cpp:84] CommandList created - 0x128384b0
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x7f6368001720, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: *WARNING* [graph.cpp:291] Failed to get compiler properties!
NPU_LOG: [GRAPH][graph.cpp:394] ze_graph_desc_2_t = format: 0x2, pInput: 0x7f6370001720, inputSize: 1808, flags: 0, pBuildFlags: --inputs_precisions="A:fp16 B:fp16 C:fp16" --inputs_layouts="A:C B:C C:C" --outputs_precisions="Y:fp16" --outputs_layouts="Y:C"
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
NPU_LOG: [CACHE][disk_cache.cpp:121] Cache missed using 9558e4b36b70c7c6a28ca2c6df5da254fb5bd6b0 key
NPU_LOG: *ERROR* [graph.cpp:418] Failed to get compiled blob!
NPU_LOG: [CMDQUEUE][cmdqueue.cpp:87] CommandQueue created - 0x7f6368000cf0
NPU_LOG: [CMDLIST][cmdlist.cpp:84] CommandList created - 0x7f6368001370
NPU_LOG: [CMDQUEUE][cmdqueue.cpp:87] CommandQueue created - 0x7f6370000cf0
NPU_LOG: [CMDLIST][cmdlist.cpp:84] CommandList created - 0x7f6370001370
```
Tests seem to rely on compiler which I have not built yet

it also implies building

- [ ] https://github.com/openvinotoolkit/npu_plugin_elf
- [ ] openvino npu plugin https://github.com/NixOS/nixpkgs/blob/f641f65b03b4b8c9f76383573d4e43845cf38c3e/pkgs/by-name/op/openvino/package.nix#L122
- [ ] https://github.com/intel/npu-nn-cost-model
- [ ] What else?
