From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Fri, 01 Mar 2024 09:56:52 +0000
Message-ID: <292043.rc1508755071@nixpkgs.nixlore.dev>
In-Reply-To: <292043.rc1505853794@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.rc1505853794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1508755071
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -1,75 +1,112 @@
> [...]
> -# https://reviews.llvm.org/rG1687f2bbe2e2aaa092f942d4a97d41fad43eedfb
> -, headersOnly ? false
>  }:
>  
>  let
>    basename = "libcxx";
> -in
> +  cxxabi = if stdenv.hostPlatform.isFreeBSD then libcxxrt else null;

> i tried to test freebsd on master but get build failures when trying

though i can fix freebsd in this change just by removing the freebsd conditionals and always building libcxx, libcxxabi together. That simplifies the derivation a little bit too. After applying the basic diff below hello and duckdb (c++ program) will build. tho, using an external libcxxrt isn't a big change either, both diffs are below.

    nix-build -A pkgsCross.x86_64-freebsd.hello
    nix-build -A pkgsCross.x86_64-freebsd.duckdb #c++ program

minimal diff to make freebsd cross work with libcxxabi
```diff
diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 2e2ce5a9ba39..8cffcc27051c 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -7,9 +7,9 @@
 
 let
   basename = "libcxx";
-  cxxabi = if stdenv.hostPlatform.isFreeBSD then libcxxrt else null;
-  cxxabiName = "lib${if cxxabi == null then "cxxabi" else cxxabi.libName}";
-  runtimes = [ "libcxx" ] ++ lib.optional (cxxabi == null) "libcxxabi";
+  cxxabi = null;
+  cxxabiName = "libcxxabi";
+  runtimes = [ "libcxx" "libcxxabi" ];
 
   # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
   useLLVM = stdenv.hostPlatform.useLLVM or false;
```
diff for freebsd to use libcxxrt again and fix linking issues
```diff
diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 2e2ce5a9ba39..50dacd80661e 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -2,6 +2,7 @@
 , monorepoSrc, runCommand, fetchpatch
 , cmake, ninja, python3, fixDarwinDylibNames, version
 , libcxxrt, libunwind
+, lndir
 , enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
@@ -25,6 +26,8 @@ let
 
   cxxCMakeFlags = [
     "-DLIBCXX_CXX_ABI=${cxxabiName}"
+  ] ++ lib.optionals (cxxabi != null) [
+    "-DLIBCXX_CXX_ABI_INCLUDE_PATHS=${lib.getDev cxxabi}/include"
   ] ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isWasi) [
     "-DLIBCXX_HAS_MUSL_LIBC=1"
   ] ++ lib.optionals useLLVM [
@@ -60,7 +63,7 @@ let
 
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   pname = basename;
   inherit version cmakeFlags;
 
@@ -85,14 +88,15 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ninja python3 ]
-    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames
+    ++ lib.optional (cxxabi != null) lndir;
 
   buildInputs = [ cxxabi ]
     ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [ libunwind ];
 
   passthru = {
     isLLVM = true;
-    inherit cxxabi;
+    cxxabi = null;
   };
 
   meta = llvm_meta // {
@@ -106,4 +110,9 @@ stdenv.mkDerivation rec {
     # UIUC License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
   };
-}
+} // lib.optionalAttrs (cxxabi != null) {
+  postInstall = ''
+    lndir ${lib.getDev cxxabi}/include ''${!outputDev}/include/c++/v1
+    lndir ${lib.getLib cxxabi}/lib ''${!outputLib}/lib
+  '';
+})
```
though segfaults on 14.0-RELEASE-p3  while loading
```
(lldb) bt
* thread #1, name = 'duckdb', stop reason = signal SIGSEGV: invalid address (fault address: 0x230)
  * frame #0: 0x0000000824c2446c libthr.so.3`__pthread_cleanup_push_imp + 28
    frame #1: 0x0000000828046c87 libc.so.7`syslog + 199
    frame #2: 0x00000008280c42ac libc.so.7`___lldb_unnamed_symbol5783 + 76
    frame #3: 0x00000008280c4260 libc.so.7`__stack_chk_fail + 16
    frame #4: 0x00000008280c424d libc.so.7`___lldb_unnamed_symbol5782 + 285
    frame #5: 0x000003c630c4ebfd ld-elf.so.1`objlist_call_init(list=0x0000000822a100f8, lockstate=0x0000000822a0ff08) at rtld.c:3089:7
    frame #6: 0x000003c630c4d8c9 ld-elf.so.1`_rtld(sp=<unavailable>, exit_proc=0x0000000822a10170, objp=0x0000000822a10178) at rtld.c:979:5
    frame #7: 0x000003c630c4ab89 ld-elf.so.1`.rtld_start at rtld_start.S:40
```
```
$ ldd duckd
duckdb:
        libssl.so.3 => /nix/store/idcx6258kmdwjmljq58yd0zfzdpplc7l-openssl-x86_64-unknown-freebsd13-3.0.13/lib/libssl.so.3 (0x3a47b7b27000)
        libcrypto.so.3 => /nix/store/idcx6258kmdwjmljq58yd0zfzdpplc7l-openssl-x86_64-unknown-freebsd13-3.0.13/lib/libcrypto.so.3 (0x3a47b7fdf000)
        libthr.so.3 => /nix/store/k7h3rdv09qk5nycarb7m7pf9lhr96q3q-libc-x86_64-unknown-freebsd13-13.1.0/lib/libthr.so.3 (0x3a47b9451000)
        libunwind.so.1 => /nix/store/zxfair3ky9ydwsv4wvxp6vpfp87zawb8-libunwind-x86_64-unknown-freebsd13-16.0.6/lib/libunwind.so.1 (0x3a47b8703000)
        libc++.so.1 => /nix/store/i3si978gqqmmih2fcpvvq04m2r8pkwl6-libcxx-x86_64-unknown-freebsd13-16.0.6/lib/libc++.so.1 (0x3a47b9c26000)
        libc++abi.so.1 => /nix/store/i3si978gqqmmih2fcpvvq04m2r8pkwl6-libcxx-x86_64-unknown-freebsd13-16.0.6/lib/libc++abi.so.1 (0x3a47bb505000)
        libm.so.5 => /nix/store/k7h3rdv09qk5nycarb7m7pf9lhr96q3q-libc-x86_64-unknown-freebsd13-13.1.0/lib/libm.so.5 (0x3a47bac21000)
        libc.so.7 => /nix/store/k7h3rdv09qk5nycarb7m7pf9lhr96q3q-libc-x86_64-unknown-freebsd13-13.1.0/lib/libc.so.7 (0x3a47bbf92000)
        [vdso] (0x3a47b7154000)
```
but will run with the system libc.
