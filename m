From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: fix cross compilation
Date: Thu, 26 Dec 2024 15:59:24 +0000
Message-ID: <368300.r2523313695@nixpkgs.nixlore.dev>
In-Reply-To: <368300@nixpkgs.nixlore.dev>
References: <368300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368300#pullrequestreview-2523313695
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are you sure this cross-compiles correctly? This does not build for me, since the tests need to be able to run host executables. Catch cmake test discovery machinery breaks:

```
CMake Error at /nix/store/zhwb328cbcnyimhlgdckn29k3w4p48gy-catch2-aarch64-unknown-linux-gnu-3.7.1/lib/cmake/Catch2/CatchAddTests.cmake:81 (message):
  Error running test executable
  '/build/source/build/bin/_unit.test.multipart_body':
```

Do you have binfmt enabled by any chance?

Do we still want to build tests even for cross compiling? I think the correct approach here is to skip building the test suite when cross-compiling entirely:

```patch
patchdiff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 3f4a00491f13..5cfa6a52796a 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeDir = "../dev";
   cmakeFlags = [
-    "-DRESTINIO_TEST=ON"
+    (lib.cmakeBool "RESTINIO_TEST" finalAttrs.doCheck)
     "-DRESTINIO_SAMPLE=OFF"
     "-DRESTINIO_BENCHMARK=OFF"
     "-DRESTINIO_WITH_SOBJECTIZER=OFF"
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DRESTINIO_DEP_CATCH2=find"
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   enableParallelChecking = false;
 
   meta = with lib; {
```
