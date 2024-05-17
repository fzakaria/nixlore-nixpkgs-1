From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Fri, 17 May 2024 20:57:29 +0000
Message-ID: <311777.rc1605540103@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600786990@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600786990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1605540103
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -13,7 +13,7 @@
>  , python3
>  , fixDarwinDylibNames
>  , version
> -, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
> +, cxxabi ? null

so if freebsd is going to use libcxxabi then all the libcxxrt code can be removed as it is now dead. here is the diff to remove it against staging-next. tested `nix-build -A tests.cc-wrapper.llvmTests` and `nix-build -A pkgsCross.x86_64-freebsd.llvmPackages_17.libcxx`.

drop-libcxxrt.diff
```diff
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 5b4c2ca56ae1..346a6f6e3fcb 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -8,27 +8,17 @@
 , runCommand
 , substitute
 , cmake
-, lndir
 , ninja
 , python3
 , fixDarwinDylibNames
 , version
-, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
-, libcxxrt
 , libunwind
 , enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
-# external cxxabi is not supported on Darwin as the build will not link libcxx
-# properly and not re-export the cxxabi symbols into libcxx
-# https://github.com/NixOS/nixpkgs/issues/166205
-# https://github.com/NixOS/nixpkgs/issues/269548
-assert cxxabi == null || !stdenv.hostPlatform.isDarwin;
 let
   basename = "libcxx";
   pname = basename;
-  cxxabiName = "lib${if cxxabi == null then "cxxabi" else cxxabi.libName}";
-  runtimes = [ "libcxx" ] ++ lib.optional (cxxabi == null) "libcxxabi";
 
   # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
   useLLVM = stdenv.hostPlatform.useLLVM or false;
@@ -46,9 +36,8 @@ let
       cp -r ${monorepoSrc}/third-party "$out"
     '') + ''
       cp -r ${monorepoSrc}/runtimes "$out"
-    '' + (lib.optionalString (cxxabi == null) ''
       cp -r ${monorepoSrc}/libcxxabi "$out"
-    '')) else src;
+    '') else src;
 
   cxxabiCMakeFlags = lib.optionals (lib.versionAtLeast release_version "18") [
     "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
@@ -66,15 +55,13 @@ let
   ];
 
   cxxCMakeFlags = [
-    "-DLIBCXX_CXX_ABI=${cxxabiName}"
-  ] ++ lib.optionals (cxxabi == null && lib.versionAtLeast release_version "16") [
+    "-DLIBCXX_CXX_ABI=libcxxabi"
+  ] ++ lib.optionals (lib.versionAtLeast release_version "16") [
     # Note: llvm < 16 doesn't support this flag (or it's broken); handled in postInstall instead.
     # Include libc++abi symbols within libc++.a for static linking libc++;
     # dynamic linking includes them through libc++.so being a linker script
     # which includes both shared objects.
     "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON"
-  ] ++ lib.optionals (cxxabi != null) [
-    "-DLIBCXX_CXX_ABI_INCLUDE_PATHS=${lib.getDev cxxabi}/include"
   ] ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isWasi) [
     "-DLIBCXX_HAS_MUSL_LIBC=1"
   ] ++ lib.optionals (lib.versionAtLeast release_version "18" && !useLLVM && stdenv.hostPlatform.libc == "glibc" && !stdenv.hostPlatform.isStatic) [
@@ -92,7 +79,7 @@ let
   ];
 
   cmakeFlags = [
-    "-DLLVM_ENABLE_RUNTIMES=${lib.concatStringsSep ";" runtimes}"
+    "-DLLVM_ENABLE_RUNTIMES=libcxx;libcxxabi"
   ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
     # libcxxabi's CMake looks as though it treats -nostdlib++ as implying -nostdlib,
     # but that does not appear to be the case for example when building
@@ -104,7 +91,7 @@ let
     "-DCMAKE_CXX_COMPILER_WORKS=ON"
     "-DUNIX=ON" # Required otherwise libc++ fails to detect the correct linker
   ] ++ cxxCMakeFlags
-    ++ lib.optionals (cxxabi == null) cxxabiCMakeFlags;
+    ++ cxxabiCMakeFlags;
 
 in
 
@@ -120,19 +107,15 @@ stdenv.mkDerivation (rec {
   '';
 
   nativeBuildInputs = [ cmake ninja python3 ]
-    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames
-    ++ lib.optional (cxxabi != null) lndir;
-
-  buildInputs = [ cxxabi ]
-    ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [ libunwind ];
-
-  # libc++.so is a linker script which expands to multiple libraries,
-  # libc++.so.1 and libc++abi.so or the external cxxabi. ld-wrapper doesn't
-  # support linker scripts so the external cxxabi needs to be symlinked in
-  postInstall = lib.optionalString (cxxabi != null) ''
-    lndir ${lib.getDev cxxabi}/include $dev/include/c++/v1
-    lndir ${lib.getLib cxxabi}/lib $out/lib
-    libcxxabi=$out/lib/lib${cxxabi.libName}.a
+    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+
+  buildInputs = lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [ libunwind ];
+
+  # vanilla FreeBSD uses libcxxrt to provide the cxxabi functionality, where
+  # nixpkgs is using the libc++abi bundled with LLVM.
+  postInstall = lib.optionalString (stdenv.hostPlatform.isFreeBSD) ''
+    ${lib.optionalString enableShared ''ln -s libc++abi.so $out/lib/libcxxrt.so''}
+    ln -s libc++abi.a $out/lib/libcxxrt.a
   ''
   # LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON doesn't work for LLVM < 16 or
   # external cxxabi libraries so merge libc++abi.a into libc++.a ourselves.
@@ -140,13 +123,12 @@ stdenv.mkDerivation (rec {
   # GNU binutils emits objects in LIFO order in MRI scripts so after the merge
   # the objects are in reversed order so a second MRI script is required so the
   # objects in the archive are listed in proper order (libc++.a, libc++abi.a)
-  + lib.optionalString (cxxabi != null || lib.versionOlder release_version "16") ''
-    libcxxabi=''${libcxxabi-$out/lib/libc++abi.a}
-    if [[ -f $out/lib/libc++.a && -e $libcxxabi ]]; then
+  + lib.optionalString (lib.versionOlder release_version "16") ''
+    if [[ -f $out/lib/libc++.a && -f $out/lib/libc++abi.a ]]; then
       $AR -M <<MRI
         create $out/lib/libc++.a
         addlib $out/lib/libc++.a
-        addlib $libcxxabi
+        addlib $out/lib/libc++abi.a
         save
         end
     MRI
```
