From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.raylib-python-cffi: add passthru tests
Date: Fri, 07 Mar 2025 19:24:16 +0000
Message-ID: <387993.patch.cb8f76c0e4d5@nixpkgs.nixlore.dev>
In-Reply-To: <387993@nixpkgs.nixlore.dev>
References: <387993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387993/commits/cb8f76c0e4d55bd62cb9cfe37ca00cf786167f25
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../raylib-python-cffi/default.nix            |  6 ++++
 .../raylib-python-cffi/passthru-tests.nix     | 29 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix

diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
index b7858d641ce6..72c501168091 100644
--- a/pkgs/development/python-modules/raylib-python-cffi/default.nix
+++ b/pkgs/development/python-modules/raylib-python-cffi/default.nix
@@ -13,6 +13,8 @@
   raygui,
   darwin,
   lib,
+  writers,
+  raylib-python-cffi,
 }:
 
 let
@@ -74,6 +76,10 @@ buildPythonPackage rec {
       CoreVideo
     ];
 
+  passthru.tests = import ./passthru-tests.nix {
+    inherit src raylib-python-cffi writers;
+  };
+
   meta = {
     description = "Python CFFI bindings for Raylib";
     homepage = "https://electronstudio.github.io/raylib-python-cffi";
diff --git a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
new file mode 100644
index 000000000000..1dfa0a68d033
--- /dev/null
+++ b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
@@ -0,0 +1,29 @@
+{
+  src,
+  raylib-python-cffi,
+  writers,
+}:
+let
+  writeTest =
+    name: path:
+    writers.writePython3Bin name {
+      libraries = [ raylib-python-cffi ];
+      doCheck = false;
+    } (builtins.readFile (src + path));
+
+in
+{
+  basic_shapes = writeTest "basic_shapes" "/examples/shapes/shapes_basic_shapes.py";
+
+  cffi_binding =
+    (writeTest "cffi_binding" "/tests/test_static_with_only_api_from_dynamic.py").overrideAttrs
+      (prev: {
+        buildCommand =
+          prev.buildCommand
+          + ''
+            substituteInPlace $out/bin/cffi_binding \
+              --replace-fail "examples/models/resources/heightmap.png" \
+                "${src}/examples/models/resources/heightmap.png"
+          '';
+      });
+}
