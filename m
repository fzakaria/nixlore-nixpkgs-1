From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Sun, 26 May 2024 20:14:18 +0000
Message-ID: <314404.c2132383906@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2132383906
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, we get past that with

```
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -16,7 +16,9 @@ let
   };
 
   git_url = "https://chromium.googlesource.com";
-
+  xcbuild' = xcbuild.override {
+    productBuildVer = "20A2408";
+  };
   # This data is from the DEPS file in the root of a V8 checkout.
   deps = {
     "base/trace_event/common" = fetchgit {
@@ -154,7 +156,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
   ] ++ lib.optionals stdenv.isDarwin [
-    xcbuild
+    xcbuild'
     llvmPackages.llvm
     python3.pkgs.setuptools
   ];
```

stolen from `pkgs/development/libraries/qt-6/default.nix`, god knows what version `20A2408` is, but that gets us to:

```
clang (LLVM option parsing): Unknown command line argument '-split-threshold-for-reg-with-hint=0'.  Try: 'clang (LLVM option parsing) --help'
clang (LLVM option parsing): Did you mean '--unroll-threshold-aggressive=0'?
```
