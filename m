From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: 0.10.1 -> 0.10.2
Date: Mon, 10 Feb 2025 22:45:34 +0000
Message-ID: <357410.c2649426695@nixpkgs.nixlore.dev>
In-Reply-To: <357410@nixpkgs.nixlore.dev>
References: <357410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357410#issuecomment-2649426695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
index 0451fc81c94c..0d08a87c8dd1 100644
--- a/pkgs/development/python-modules/flaxlib/default.nix
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   flax,
   tomlq,
@@ -16,6 +17,22 @@
   pkg-config,
 }:
 
+let
+  nanobind-wrapper = stdenv.mkDerivation {
+    pname = "nanobind-wrapper";
+    version = nanobind.version;
+
+    src = ./nanobind-wrapper;
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildFlags = [ "nanobind-static" ];
+
+    env.CMAKE_PREFIX_PATH = "${nanobind}/${python.sitePackages}/nanobind";
+  };
+in
 buildPythonPackage rec {
   pname = "flaxlib";
   version = "0.0.1-a1";
@@ -48,20 +65,19 @@ buildPythonPackage rec {
   };
 
   dontUseCmakeConfigure = true;
-  preConfigure = ''
-    export CMAKE_PREFIX_PATH=$(${python.interpreter} -m nanobind --cmake_dir)
-  '';
 
   build-system = [
     meson-python
     nanobind
     ninja
   ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
-  buildInputs = [ nanobind ];
+
+  buildInputs = [ nanobind-wrapper ];
 
   pythonImportsCheck = [ "flaxlib" ];
 
@@ -77,9 +93,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/flax/tree/main/flaxlib";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    # Since flax 0.10.2, flaxlib uses meson-python and it fails to detect nanobind:
-    #    Run-time dependency nanobind found: NO (tried pkgconfig and cmake)
-    #    ../meson.build:8:15: ERROR: Dependency "nanobind" not found, tried pkgconfig and cmake
-    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/flaxlib/nanobind-wrapper/CMakeLists.txt b/pkgs/development/python-modules/flaxlib/nanobind-wrapper/CMakeLists.txt
new file mode 100644
index 000000000000..17c59239ce08
--- /dev/null
+++ b/pkgs/development/python-modules/flaxlib/nanobind-wrapper/CMakeLists.txt
@@ -0,0 +1,9 @@
+cmake_minimum_required(VERSION 3.31)
+project(nanobind-wrapper)
+
+find_package(Python COMPONENTS Interpreter Development REQUIRED)
+find_package(nanobind CONFIG REQUIRED)
+nanobind_build_library(nanobind-static)
+set_property(TARGET nanobind-static PROPERTY EXPORT_NAME nanobind)
+install(TARGETS nanobind-static EXPORT nanobind-static)
+install(EXPORT nanobind-static FILE nanobindConfig.cmake DESTINATION lib/nanobind/cmake)

```
