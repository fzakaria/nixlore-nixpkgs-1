From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stormpy: init at 1.10.0-unstable-2025-07-14
Date: Tue, 24 Jun 2025 13:51:59 +0000
Message-ID: <419571.patch.2939bfdfd7d9@nixpkgs.nixlore.dev>
In-Reply-To: <419571@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571/commits/2939bfdfd7d95c68cb222e116d7ec7e55e9235cf
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stormpy/default.nix        | 103 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/stormpy/default.nix

diff --git a/pkgs/development/python-modules/stormpy/default.nix b/pkgs/development/python-modules/stormpy/default.nix
new file mode 100644
index 000000000000..089182ec9412
--- /dev/null
+++ b/pkgs/development/python-modules/stormpy/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  stormchecker,
+  carl-storm,
+  carl-parser,
+  storm-eigen,
+  fetchFromGitHub,
+  cmake,
+  pybind11,
+  boost,
+  z3,
+  glpk,
+  xercesc,
+  spot-automata,
+  setuptools,
+  scikit-build,
+  scikit-build-core,
+  ninja,
+  deprecated,
+}:
+
+let
+  finalAttrs = {
+    pname = "stormpy";
+    version = "1.10.0-unstable-2025-07-14";
+    format = "pyproject";
+
+    src = fetchFromGitHub {
+      owner = "moves-rwth";
+      repo = "stormpy";
+      rev = "7e3984fcb2d4ea9f2d891f5fad7cfc15c01fda92";
+      hash = "sha256-WaPtePdoOB/KScwrK/GNMcErv5YOcVJZQ8vBSaULysk=";
+    };
+
+    nativeBuildInputs = [
+      setuptools
+      cmake
+      ninja
+    ];
+
+    buildInputs = [
+      stormchecker
+      carl-storm
+      carl-parser
+      pybind11
+      boost
+      z3
+      glpk
+      xercesc
+      spot-automata
+      storm-eigen
+      scikit-build-core
+    ];
+
+    propagatedBuildInputs = [
+      stormchecker
+      deprecated
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt\
+        --replace-warn "include(resources/include_pybind11.cmake)" "find_package(pybind11 REQUIRED)" \
+    '';
+
+    postConfigure = "cd ..";
+
+    cmakeFlags = [
+      #"-DSTORM_DIR_HINT=${stormchecker.out}/lib/CMake/storm"
+      "-DCARL_DIR_HINT=${carl-storm.out}/lib/cmake"
+      "-Dcarl_DIR=${carl-storm.out}/lib/cmake"
+      "-DZ3_DIR=${z3.dev}/lib/cmake/z3"
+      "-DCARLSPARSER_DIR_HINT=${carl-parser.out}/lib/cmake/carlparser"
+      "-Dpybind11_DIR=${pybind11.out}/share/cmake/pybind11"
+      "-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=${placeholder "out"}/${python.sitePackages}/stormpy"
+    ];
+
+    env = {
+      CMAKE_ARGS = lib.concatStringsSep " " [
+        #"-DSTORM_DIR_HINT=${stormchecker}/lib/cmake/storm"
+        "-DCARL_DIR_HINT=${carl-storm}/lib/cmake"
+        "-Dcarl_DIR=${carl-storm}/lib/cmake"
+        "-DZ3_DIR=${z3.dev}/lib/cmake/z3"
+        "-DCARLPARSER_DIR_HINT=${carl-parser}/lib/cmake/carlparser"
+        "-Dpybind11_DIR=${pybind11}/share/cmake/pybind11"
+        "-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=${placeholder "out"}/${python.sitePackages}/stormpy"
+      ];
+
+      NIX_CFLAGS_COMPILE = "-I${storm-eigen}/include/eigen3";
+
+    };
+
+    meta = {
+      description = "Bindings for the storm model checker";
+      homepage = "https://moves-rwth.github.io/stormpy";
+      license = lib.licenses.gpl3Plus;
+      maintainers = [ lib.maintainers.astrobeastie ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    };
+  };
+in
+buildPythonPackage finalAttrs
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..65971eb19efa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17414,6 +17414,8 @@ self: super: with self; {
 
   storage3 = callPackage ../development/python-modules/storage3 { };
 
+  stormpy = callPackage ../development/python-modules/stormpy { };
+
   stp = toPythonModule (pkgs.stp.override { python3 = self.python; });
 
   stransi = callPackage ../development/python-modules/stransi { };
