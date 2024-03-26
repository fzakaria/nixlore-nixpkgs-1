From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] Avoid top-level `with ...;` in pkgs/tools/misc/pre-commit/default.nix
Date: Tue, 26 Mar 2024 19:01:18 +0000
Message-ID: <299278.patch.dce404742fc0@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/dce404742fc039707eb8c3630538766d0fe5484c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pre-commit/default.nix | 27 +++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 04b485427547..102f738eb938 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -15,7 +15,28 @@
 , pre-commit
 }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers optionalString;
+
+  inherit (python3Packages)
+    buildPythonApplication
+    cfgv
+    identify
+    nodeenv
+    pytestCheckHook
+    pytest-env
+    pytest-forked
+    pytest-xdist
+    pythonOlder
+    pyyaml
+    re-assert
+    setuptools
+    stdenv
+    toml
+    virtualenv
+    ;
+in
+
 buildPythonApplication rec {
   pname = "pre-commit";
   version = "3.6.2";
@@ -81,7 +102,7 @@ buildPythonApplication rec {
     "--forked"
   ];
 
-  preCheck = lib.optionalString (!(stdenv.isLinux && stdenv.isAarch64)) ''
+  preCheck = optionalString (!(stdenv.isLinux && stdenv.isAarch64)) ''
     # Disable outline atomics for rust tests on aarch64-linux.
     export RUSTFLAGS="-Ctarget-feature=-outline-atomics"
   '' + ''
@@ -182,7 +203,7 @@ buildPythonApplication rec {
     package = pre-commit;
   };
 
-  meta = with lib; {
+  meta = {
     description = "A framework for managing and maintaining multi-language pre-commit hooks";
     homepage = "https://pre-commit.com/";
     license = licenses.mit;
