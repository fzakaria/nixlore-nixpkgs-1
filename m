From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.xtensor-python: 0.27.0 -> 0.28.0
Date: Thu, 05 Jun 2025 18:53:21 +0000
Message-ID: <414307.patch.a5d337280581@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307/commits/a5d3372805815bac6b5f5d4580eb9e343e54795f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xtensor-python/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
index e946500d6df3..3a9288570f7c 100644
--- a/pkgs/development/python-modules/xtensor-python/default.nix
+++ b/pkgs/development/python-modules/xtensor-python/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  toPythonModule,
   stdenv,
+  toPythonModule,
   fetchFromGitHub,
   cmake,
   gtest,
@@ -13,23 +13,23 @@
 toPythonModule (
   stdenv.mkDerivation (finalAttrs: {
     pname = "xtensor-python";
-    version = "0.27.0";
+    version = "0.28.0";
 
     src = fetchFromGitHub {
       owner = "xtensor-stack";
       repo = "xtensor-python";
-      rev = finalAttrs.version;
-      hash = "sha256-Cy/aXuiriE/qxSd4Apipzak30DjgE7jX8ai1ThJ/VnE=";
+      tag = finalAttrs.version;
+      hash = "sha256-xByqAYtSRKOnllMUFdRM25bXGft/43EEpEMIlcjdrgE=";
     };
 
     nativeBuildInputs = [ cmake ];
     buildInputs = [ pybind11 ];
     nativeCheckInputs = [ gtest ];
-    doCheck = true;
+    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     cmakeFlags = [
       # Always build the tests, even if not running them, because testing whether
       # they can be built is a test in itself.
-      "-DBUILD_TESTS=ON"
+      (lib.cmakeBool "BUILD_TESTS" true)
     ];
 
     propagatedBuildInputs = [
