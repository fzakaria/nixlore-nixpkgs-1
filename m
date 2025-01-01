From: "fondfinnel" <fondfinnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.triton
Date: Wed, 01 Jan 2025 20:21:11 +0000
Message-ID: <369284.c2567134489@nixpkgs.nixlore.dev>
In-Reply-To: <369284@nixpkgs.nixlore.dev>
References: <369284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369284#issuecomment-2567134489
X-GitHub-Login: fondfinnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here as it's a dependency for beets, which uses torch.

Fastfetch:
```
OS  NixOS 25.05.20241209.a73246e (Warbler) x86_64
Kernel  Linux 6.6.63
Packages  2681 (nix-system), 919 (nix-user), 21 (flatpak)
WM  Hyprland (Wayland)
Terminal  kitty 0.37.0
Shell  fish 3.7.1
------------
CPU  AMD Ryzen 9 3900X (24) @ 5.26 GHz
GPU  NVIDIA GeForce RTX 3060 Lite Hash Rate [Discrete]
Memory  9.54 GiB / 62.72 GiB (15%)
Disk (/)  1.15 TiB / 1.79 TiB (64%) - ext4
```
`nix log /nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv | tail --lines 100 -`:
```
/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv^*'
# | check:232'1                                                                                                                                                                                                                           ?                            possible intended match
# |             76:  %0 = "test.convert_to_sdot_acc_sat_op"(%arg0, %arg0, %arg0) {format = #spirv.packed_vector_format<PackedVectorFormat4x8Bit>} : (i32, i32, i32) -> i32 
# | check:232'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |             77:  return %0 : i32 
# | check:232'0     ~~~~~~~~~~~~~~~~~
# |             78:  } 
# | check:232'0     ~~~
# |             79:  func.func @sudot_acc_sat_vector_4xi8_i32_capabilities(%arg0: vector<4xi8>, %arg1: i32) -> i32 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.0, [DotProduct, DotProductInput4x8Bit], [SPV_KHR_integer_dot_product]>, #spirv.resource_limits<>>} { 
# | check:232'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# | check:243'0                                                           X~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ error: no match found
# | check:243'1                                                                                                                                                                                                                                            ?                            possible intended match
# |             80:  %0 = "test.convert_to_sudot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi8>, vector<4xi8>, i32) -> i32 
# | check:243'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |             81:  return %0 : i32 
# | check:243'0     ~~~~~~~~~~~~~~~~~
# |             82:  } 
# | check:243'0     ~~~
# |             83:  func.func @udot_acc_sat_vector_4xi8_i32_missing_capability1(%arg0: vector<4xi8>, %arg1: i32) -> i32 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.0, [DotProduct, DotProductInputAll, Int16, Int64], [SPV_KHR_integer_dot_product]>, #spirv.resource_limits<>>} { 
# | check:243'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |             84:  %0 = "test.convert_to_udot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi8>, vector<4xi8>, i32) -> i32 
# |             85:  return %0 : i32 
# |             86:  } 
# |             87:  func.func @udot_acc_sat_vector_4xi8_i32_missing_capability2(%arg0: vector<4xi8>, %arg1: i32) -> i32 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.0, [DotProductInputAll, DotProductInput4x8Bit, Int16, Int64], [SPV_KHR_integer_dot_product]>, #spirv.resource_limits<>>} { 
# |             88:  %0 = "test.convert_to_udot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi8>, vector<4xi8>, i32) -> i32 
# |             89:  return %0 : i32 
# |             90:  } 
# |             91:  func.func @udot_acc_sat_vector_4xi16_i64_capabilities(%arg0: vector<4xi16>, %arg1: i64) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.0, [DotProduct, DotProductInputAll, Int16, Int64], [SPV_KHR_integer_dot_product]>, #spirv.resource_limits<>>} { 
# | check:273'0                                                           X~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ error: no match found
# | check:273'1                                                                                                                                                                                                                                                        ?                            possible intended match
# |             92:  %0 = "test.convert_to_udot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi16>, vector<4xi16>, i64) -> i64 
# | check:273'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |             93:  return %0 : i64 
# | check:273'0     ~~~~~~~~~~~~~~~~~
# |             94:  } 
# | check:273'0     ~~~
# |             95:  func.func @udot_acc_sat_vector_4xi16_i64_missing_capability1(%arg0: vector<4xi16>, %arg1: i64) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.0, [DotProductInputAll, Int16, Int64], [SPV_KHR_integer_dot_product]>, #spirv.resource_limits<>>} { 
# | check:273'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |             96:  %0 = "test.convert_to_udot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi16>, vector<4xi16>, i64) -> i64 
# |              .
# |              .
# |              .
# |            129:  func.func @module_implied_extension() attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.5, [VulkanMemoryModel, PhysicalStorageBufferAddresses], []>, #spirv.resource_limits<>>} { 
# |            130:  spirv.module PhysicalStorageBuffer64 Vulkan { 
# |            131:  } 
# |            132:  return 
# |            133:  } 
# |            134:  func.func @udot_vector_4xi16_i64_implied_extension(%arg0: vector<4xi16>) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.6, [DotProduct, DotProductInputAll, Int16, Int64], []>, #spirv.resource_limits<>>} { 
# | check:372'0                                                        X~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ error: no match found
# | check:372'1                                                                                                  ?                                                                                                                                        possible intended match
# |            135:  %0 = "test.convert_to_udot_op"(%arg0, %arg0) : (vector<4xi16>, vector<4xi16>) -> i64 
# | check:372'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |            136:  return %0 : i64 
# | check:372'0     ~~~~~~~~~~~~~~~~~
# |            137:  } 
# | check:372'0     ~~~
# |            138:  func.func @udot_vector_4xi16_i64_missing_extension(%arg0: vector<4xi16>) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.5, [DotProduct, DotProductInputAll, Int16, Int64], []>, #spirv.resource_limits<>>} { 
# | check:372'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |            139:  %0 = "test.convert_to_udot_op"(%arg0, %arg0) : (vector<4xi16>, vector<4xi16>) -> i64 
# |            140:  return %0 : i64 
# |            141:  } 
# |            142:  func.func @sdot_acc_sat_vector_4xi16_i64_implied_extension(%arg0: vector<4xi16>, %arg1: i64) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.6, [DotProduct, DotProductInputAll, Int16, Int64], []>, #spirv.resource_limits<>>} { 
# | check:394'0                                                                X~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ error: no match found
# | check:394'1                                                                                                                                                                                                                                  ?                            possible intended match
# |            143:  %0 = "test.convert_to_sdot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi16>, vector<4xi16>, i64) -> i64 
# | check:394'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |            144:  return %0 : i64 
# | check:394'0     ~~~~~~~~~~~~~~~~~
# |            145:  } 
# | check:394'0     ~~~
# |            146:  func.func @sdot_acc_sat_vector_4xi16_i64_missing_extension(%arg0: vector<4xi16>, %arg1: i64) -> i64 attributes {spirv.target_env = #spirv.target_env<#spirv.vce<v1.5, [DotProduct, DotProductInputAll, Int16, Int64], []>, #spirv.resource_limits<>>} { 
# | check:394'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# |            147:  %0 = "test.convert_to_sdot_acc_sat_op"(%arg0, %arg0, %arg1) : (vector<4xi16>, vector<4xi16>, i64) -> i64 
# |              .
# |              .
# |              .
# | >>>>>>
# `-----------------------------
# error: command failed with exit status: 1

--

********************
Testing:  0.. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90.. 
********************
Failed Tests (2):
  MLIR :: Dialect/SPIRV/IR/availability.mlir
  MLIR :: Dialect/SPIRV/IR/target-env.mlir


Testing Time: 157.39s

Total Discovered Tests: 62430
  Skipped          :   336 (0.54%)
  Unsupported      : 23826 (38.16%)
  Passed           : 38198 (61.19%)
  Expectedly Failed:    68 (0.11%)
  Failed           :     2 (0.00%)
FAILED: CMakeFiles/check-all /build/source/llvm/build/CMakeFiles/check-all 
cd /build/source/llvm/build && /nix/store/c1r53bm7qq1nkn9s263yv4z1f8x2zr1w-python3-3.12.8-env/bin/python3.12 /build/source/llvm/build/./bin/llvm-lit -sv /build/source/llvm/build/utils/mlgo-utils /build/source/llvm/build/tools/mlir/test /build/source/llvm/build/utils/lit /build/source/llvm/build/test
ninja: build stopped: subcommand failed.
```
