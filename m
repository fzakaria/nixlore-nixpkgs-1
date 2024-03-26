From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocmPackages_[56].miopen` tests fail to build, `rocmPackages_6.miopen` is broken
Date: Tue, 26 Mar 2024 23:24:45 +0000
Message-ID: <299156.c2021632414@nixpkgs.nixlore.dev>
In-Reply-To: <299156@nixpkgs.nixlore.dev>
References: <299156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299156#issuecomment-2021632414
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information: synced to c77e28a0137b288ed46550d8940301b2f79903c0 with `buildTests = true`:
```
In file included from /build/source/test/gtest/log.cpp:26:
/build/source/test/gtest/log.hpp:28:10: fatal error: 'gtest/gtest.h' file not found
#include <gtest/gtest.h>
         ^~~~~~~~~~~~~~~
In file included from /build/source/test/gtest/tuna_net.cpp:1:
In file included from /build/source/test/gtest/../gtest/ai_heuristics.hpp:29:
/build/source/test/gtest/../gtest/cba.hpp:30:10: fatal error: 'gtest/gtest.h' file not found
#include <gtest/gtest.h>
         ^~~~~~~~~~~~~~~
1 error generated when compiling for gfx906.
```
Putting `gtest` in `buildInputs`:
```
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index f78bcb602e69..63cc9c847441 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -30,7 +30,7 @@
 , roctracer
 , python3Packages
 , buildDocs ? false # Needs internet because of rocm-docs-core
-, buildTests ? false
+, buildTests ? true
 }:

 let
@@ -155,6 +155,7 @@ in stdenv.mkDerivation (finalAttrs: {
     python3Packages.breathe
     python3Packages.myst-parser
   ] ++ lib.optionals buildTests [
+    gtest
     zlib
   ];
```
The errors become missing symbol problems, e.g.:
```
[ 79%] Built target test_gpu_reference_kernel
[ 79%] Building CXX object test/CMakeFiles/test_tensor_copy.dir/tensor_copy.cpp.o
[ 79%] Linking CXX executable ../../bin/test_tuna_net
ld.lld: error: undefined symbol: testing::AssertionSuccess()
>>> referenced by platform.cpp
>>>               CMakeFiles/test_tuna_net.dir/platform.cpp.o:(DevMem::~DevMem())
>>> referenced by log.cpp
>>>               CMakeFiles/test_tuna_net.dir/log.cpp.o:(setEnvironmentVariable(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>>
>>> referenced by log.cpp
>>>               CMakeFiles/test_tuna_net.dir/log.cpp.o:(unSetEnvironmentVariable(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>
>>> referenced 8 more times

ld.lld: error: undefined symbol: testing::Message::Message()
>>> referenced by platform.cpp
>>>               CMakeFiles/test_tuna_net.dir/platform.cpp.o:(DevMem::~DevMem())
>>> referenced by log.cpp
>>>               CMakeFiles/test_tuna_net.dir/log.cpp.o:(TestLogFun(std::function<void (miopenTensorDescriptor* const&, miopenTensorDescriptor* const&, miopen>
>>> referenced by log.cpp
>>>               CMakeFiles/test_tuna_net.dir/log.cpp.o:(TestLogFun(std::function<void (miopenTensorDescriptor* const&, miopenTensorDescriptor* const&, miopen>
>>> referenced 22 more times
```
