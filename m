From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: osl
Date: Thu, 02 Nov 2023 17:02:17 +0000
Message-ID: <262633.c1791130072@nixpkgs.nixlore.dev>
In-Reply-To: <262633@nixpkgs.nixlore.dev>
References: <262633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262633#issuecomment-1791130072
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tracked it down to [this commit updating zlib](https://github.com/NixOS/nixpkgs/commit/20a575b98ea6e654b0306f5661ac635a0534472b), and reverting it seems to fix it.

I also believe it's a cmake issue. Consider this CMakeLists.txt file
```cmake
cmake_minimum_required(VERSION 3.25)

project(test)

find_package(ZLIB)
```
Output:
```
-- The C compiler identification is GNU 12.3.0
-- The CXX compiler identification is GNU 12.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found ZLIB: /nix/store/s5gzrzha72q79v92wqq61x9ir8xiwbxk-zlib-1.3/lib/libz.so (found version "1.3.#define ZLIB_VERSION "1.3"")  
-- Configuring done (0.4s)
-- Generating done (0.0s)
-- Build files have been written to: /home/space/repos/tmp/build
```

Maybe because the header `zlib.h`changed `#define ZLIB_VERSION "1.2.13"` to `#define ZLIB_VERSION "1.3"` ([see diff](https://github.com/madler/zlib/compare/v1.2.13...v1.3)? But if I'm reading the [`FindZLIB.cmake` file](https://github.com/Kitware/CMake/blob/1233f2d57a3f51b902e1ae691aaeb7cb7ad3d095/Modules/FindZLIB.cmake#L177) correctly, I think it should just set the version to an empty string?

Either way, this patch seems to fix it
```diff
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/d
efault.nix
index 9fccef25da17..12ce729b97e9 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -38,7 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/wukwpIBPbwnUws6geH5qBPNOd4Byl4Pi/NVcC76WT4=";
   };

-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    # TODO Remove next patch update
+    substituteInPlace zlib.h \
+      --replace '"1.3"' '"1.3.0"'
+  '' +
+  lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace configure \
       --replace '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
       --replace 'AR="libtool"' 'AR="${stdenv.cc.targetPrefix}ar"' \

```

I don't think it's worth raising with zlib because with the next patch version they're going to fix it anyway. It might be worth warning them in advance of 1.4.
It's probably worth raising with cmake, because they will want to support all version, and then zlib won't have to care anymore either.

I can open a PR for this tomorrow or when I have time, but don't wait for me if anybody wants to do it before.
