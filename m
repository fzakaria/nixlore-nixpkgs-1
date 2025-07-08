From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx: add linux support, clean up
Date: Tue, 08 Jul 2025 19:19:07 +0000
Message-ID: <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
In-Reply-To: <423575@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575/commits/a24d6f3859117c07ae0210d7578629c0bd9fd9e6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mlx/darwin-build-fixes.patch              |  15 ---
 .../python-modules/mlx/default.nix            | 109 ++++++++++--------
 2 files changed, 60 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mlx/darwin-build-fixes.patch

diff --git a/pkgs/development/python-modules/mlx/darwin-build-fixes.patch b/pkgs/development/python-modules/mlx/darwin-build-fixes.patch
deleted file mode 100644
index b7770a4538f5..000000000000
--- a/pkgs/development/python-modules/mlx/darwin-build-fixes.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ab8aea44..9e1b06f4 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -100,9 +100,7 @@ elseif(MLX_BUILD_METAL)
-   endif()
- 
-   # Throw an error if xcrun not found
--  execute_process(
--    COMMAND zsh "-c" "/usr/bin/xcrun -sdk macosx --show-sdk-version"
--    OUTPUT_VARIABLE MACOS_SDK_VERSION COMMAND_ERROR_IS_FATAL ANY)
-+  set(MACOS_SDK_VERSION @sdkVersion@)
- 
-   if(${MACOS_SDK_VERSION} LESS 14.0)
-     message(
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index b05c0224608b..cbc95af63ed9 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -2,38 +2,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  replaceVars,
   stdenv,
 
+  # sources
+  fmt_10,
+  nlohmann_json,
+
   # build-system
+  cmake,
+  nanobind,
   setuptools,
 
   # nativeBuildInputs
-  cmake,
+  xcbuild,
+  zsh,
 
   # buildInputs
   apple-sdk_14,
-  fmt_10,
-  nanobind,
-  nlohmann_json,
-  pybind11,
+  blas,
+  lapack,
 
   # tests
   numpy,
   pytestCheckHook,
   python,
   runCommand,
+  torch,
 }:
 
 let
-  # static dependencies included directly during compilation
-  gguf-tools = fetchFromGitHub {
-    owner = "antirez";
-    repo = "gguf-tools";
-    rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
-    hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
-  };
-
   mlx = buildPythonPackage rec {
     pname = "mlx";
     version = "0.26.3";
@@ -46,13 +43,10 @@ let
       hash = "sha256-hbqV/2KYGJ1gyExZd5bgaxTdhl5+Gext+U/+1KAztMU=";
     };
 
-    patches = [
-      (replaceVars ./darwin-build-fixes.patch {
-        sdkVersion = apple-sdk_14.version;
-      })
-    ];
-
     postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "/usr/bin/xcrun" "xcrun"
+
       substituteInPlace pyproject.toml \
         --replace-fail "nanobind==2.4.0" "nanobind>=2.4.0"
 
@@ -69,52 +63,69 @@ let
       export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
     '';
 
-    # updates the wrong fetcher rev attribute
-    passthru.skipBulkUpdate = true;
-
-    env = {
-      PYPI_RELEASE = version;
-      CMAKE_ARGS = toString [
-        # NOTE The `metal` command-line utility used to build the Metal kernels is not open-source.
-        # To build mlx with Metal support in Nix, you'd need to use one of the sandbox escape
-        # hatches which let you interact with a native install of Xcode, such as `composeXcodeWrapper`
-        # or by changing the upstream (e.g., https://github.com/zed-industries/zed/discussions/7016).
-        (lib.cmakeBool "MLX_BUILD_METAL" false)
-        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
-        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
-        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_10.src}")
-      ];
-    };
+    env.PYPI_RELEASE = "1";
+
+    env.CMAKE_ARGS =
+      let
+        gguf-tools-src = fetchFromGitHub {
+          owner = "antirez";
+          repo = "gguf-tools";
+          rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
+          hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
+        };
+      in
+      toString (
+        [
+          # NOTE The `metal` command-line utility used to build the Metal kernels is not open-source.
+          # To build mlx with Metal support in Nix, you'd need to use one of the sandbox escape
+          # hatches which let you interact with a native install of Xcode, such as `composeXcodeWrapper`
+          # or by changing the upstream (e.g., https://github.com/zed-industries/zed/discussions/7016).
+          (lib.cmakeBool "MLX_BUILD_METAL" false)
+          (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools-src}")
+          (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+          (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_10.src}")
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          # RPATH of binary contains a forbidden reference to /build/
+          (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+          # the default is lib64, which is not in the RPATH of the core binary
+          (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+        ]
+      );
 
     build-system = [
-      setuptools
-    ];
-
-    nativeBuildInputs = [
       cmake
+      nanobind
+      setuptools
     ];
 
-    buildInputs = [
-      apple-sdk_14
-      fmt_10
-      gguf-tools
-      nanobind
-      nlohmann_json
-      pybind11
+    nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild
+      zsh
     ];
 
-    pythonImportsCheck = [ "mlx" ];
+    buildInputs =
+      lib.optionals stdenv.hostPlatform.isDarwin [
+        apple-sdk_14
+      ]
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+        blas
+        lapack
+      ];
 
     # Run the mlx Python test suite.
     nativeCheckInputs = [
       numpy
       pytestCheckHook
+      torch
     ];
 
     pytestFlagsArray = [
       "python/tests/"
     ];
 
+    pythonImportsCheck = [ "mlx" ];
+
     # Additional testing by executing the example Python scripts supplied with mlx
     # using the version of the library we've built.
     passthru.tests = {
@@ -142,7 +153,7 @@ let
       description = "Array framework for Apple silicon";
       changelog = "https://github.com/ml-explore/mlx/releases/tag/${src.tag}";
       license = lib.licenses.mit;
-      platforms = [ "aarch64-darwin" ];
+      platforms = [ "aarch64-darwin" ] ++ lib.platforms.linux;
       maintainers = with lib.maintainers; [
         viraptor
         Gabriella439
