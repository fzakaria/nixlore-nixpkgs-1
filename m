From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtensor: 0.25.0 -> 0.26.0
Date: Fri, 20 Jun 2025 20:47:29 +0000
Message-ID: <414307.r2947249723@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307#pullrequestreview-2947249723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Review 414307
+ Add guard for `doCheck`
+ To be consistent with xtensor build system and use `cmakeBool` instead of string literal.

```diff
diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
index d866ceccbe77..95383db3a7c7 100644
--- a/pkgs/by-name/xt/xtensor/package.nix
+++ b/pkgs/by-name/xt/xtensor/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "XTENSOR_CHECK_DIMENSION" enableBoundChecks)
   ];

-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

   nativeCheckInputs = [ doctest ];

diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
index cb71731f9c11..4af1be251efc 100644
--- a/pkgs/development/python-modules/xtensor-python/default.nix
+++ b/pkgs/development/python-modules/xtensor-python/default.nix
@@ -29,10 +29,10 @@ toPythonModule (
     cmakeFlags = [
       # Always build the tests, even if not running them, because testing whether
       # they can be built is a test in itself.
-      "-DBUILD_TESTS=ON"
+      (lib.cmakeBool "BUILD_TESTS" true)
     ];

-    doCheck = true;
+    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

     nativeCheckInputs = [ gtest ];


```
