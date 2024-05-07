From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] onnxruntime-genai: 0.2.0-rc4 -> 0.4.0
Date: Tue, 07 May 2024 16:29:24 +0000
Message-ID: <309883.patch.f03b79c6af17@nixpkgs.nixlore.dev>
In-Reply-To: <309883@nixpkgs.nixlore.dev>
References: <309883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309883/commits/f03b79c6af17e489d84025221a535e09356c1e47
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-dont-copy-files-into-wheel.patch     |  9 +--
 .../onnxruntime-genai/0002-update-link.patch  | 58 +++++++++++++++++++
 pkgs/by-name/on/onnxruntime-genai/package.nix | 25 +++++---
 3 files changed, 81 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/on/onnxruntime-genai/0002-update-link.patch

diff --git a/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch b/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
index 8734733d86e9..9f7281fc9f55 100644
--- a/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
+++ b/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
@@ -1,16 +1,17 @@
 diff --git a/src/python/CMakeLists.txt b/src/python/CMakeLists.txt
-index bc85d8b..b76f7f4 100644
+index 6472fe3a..fa029df1 100644
 --- a/src/python/CMakeLists.txt
 +++ b/src/python/CMakeLists.txt
-@@ -44,14 +44,6 @@ if(BUILD_WHEEL)
+@@ -55,15 +55,6 @@ if(BUILD_WHEEL)
  
    # Copy over any additional python files
    file(COPY "${CMAKE_CURRENT_SOURCE_DIR}/py/" DESTINATION ${WHEEL_TARGET_NAME}/)
+-  file(COPY "${CMAKE_CURRENT_SOURCE_DIR}/package_description.md" DESTINATION ${WHEEL_FILES_DIR}/)
 -  file(COPY "${CMAKE_SOURCE_DIR}/ThirdPartyNotices.txt" DESTINATION ${WHEEL_TARGET_NAME}/)
--
+-  file(COPY "${CMAKE_SOURCE_DIR}/LICENSE" DESTINATION ${WHEEL_TARGET_NAME}/)
 -  add_custom_command(TARGET python POST_BUILD
 -    COMMAND ${CMAKE_COMMAND} -E copy
--    ${onnxruntime_libs} $<TARGET_FILE:python>
+-    ${ortgenai_embed_libs} $<TARGET_FILE:python>
 -    ${WHEEL_TARGET_NAME}
 -    COMMENT "Copying files to wheel directory: ${WHEEL_TARGET_NAME}"
 -  )
diff --git a/pkgs/by-name/on/onnxruntime-genai/0002-update-link.patch b/pkgs/by-name/on/onnxruntime-genai/0002-update-link.patch
new file mode 100644
index 000000000000..e585f55457e2
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-genai/0002-update-link.patch
@@ -0,0 +1,58 @@
+diff --git a/benchmark/c/CMakeLists.txt b/benchmark/c/CMakeLists.txt
+index 98501f20..ad100551 100644
+--- a/benchmark/c/CMakeLists.txt
++++ b/benchmark/c/CMakeLists.txt
+@@ -24,9 +24,13 @@ add_executable(model_benchmark ${model_benchmark_srcs})
+ target_include_directories(model_benchmark PRIVATE
+   ${CMAKE_CURRENT_SOURCE_DIR}
+   ${CMAKE_SOURCE_DIR}/src  # directory containing the ort_genai headers
++  ${onnxruntime_extensions_SOURCE_DIR}/include
++  ${onnxruntime_extensions_SOURCE_DIR}/shared/api
+ )
+ 
+ target_link_libraries(model_benchmark PRIVATE onnxruntime-genai-static ${ONNXRUNTIME_LIB})
++target_link_libraries(model_benchmark PUBLIC onnxruntime_extensions)
++target_link_libraries(model_benchmark PRIVATE onnxruntime_extensions)
+ 
+ target_link_directories(model_benchmark PRIVATE ${ORT_LIB_DIR})
+ 
+diff --git a/src/python/CMakeLists.txt b/src/python/CMakeLists.txt
+index 6472fe3a..aee8abe9 100644
+--- a/src/python/CMakeLists.txt
++++ b/src/python/CMakeLists.txt
+@@ -102,20 +102,4 @@ if(BUILD_WHEEL)
+     list(APPEND modified_exclude_list "--exclude" ${item})
+   endforeach()
+ 
+-  if(MANYLINUX)
+-    add_custom_target(PyPackageBuild ALL
+-      COMMAND ${PYTHON_EXECUTABLE} -m pip wheel --no-deps .
+-      COMMAND ${CMAKE_COMMAND} -E remove ${WHEEL_TARGET_NAME}/onnxruntime_genai.cpython-*
+-      COMMAND auditwheel repair onnxruntime_genai*linux_x86_64.whl -w ${WHEEL_FILES_DIR} ${modified_exclude_list}
+-      WORKING_DIRECTORY "${WHEEL_FILES_DIR}"
+-      COMMENT "Building wheel with MANYLINUX on ${WHEEL_FILES_DIR}"
+-    )
+-  else()
+-    add_custom_target(PyPackageBuild ALL
+-      COMMAND ${PYTHON_EXECUTABLE} -m pip wheel --no-deps .
+-      WORKING_DIRECTORY "${WHEEL_FILES_DIR}"
+-      COMMENT "Building wheel on ${WHEEL_FILES_DIR}"
+-    )
+-  endif()
+-  add_dependencies(PyPackageBuild python)
+ endif()
+\ No newline at end of file
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index da3502bb..e500b1b3 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -25,6 +25,9 @@ target_link_libraries(unit_tests PRIVATE
+   onnxruntime-genai-static
+   GTest::gtest_main
+ )
++target_link_libraries(unit_tests PRIVATE onnxruntime_extensions)
++target_link_libraries(unit_tests PUBLIC onnxruntime_extensions)
++
+ 
+ if(NOT (CMAKE_SYSTEM_NAME STREQUAL "Android" OR CMAKE_SYSTEM_NAME STREQUAL "Linux"))
+ target_link_libraries(unit_tests PRIVATE ${ONNXRUNTIME_LIB})
diff --git a/pkgs/by-name/on/onnxruntime-genai/package.nix b/pkgs/by-name/on/onnxruntime-genai/package.nix
index 1437fb94d70d..eb51b4e002c4 100644
--- a/pkgs/by-name/on/onnxruntime-genai/package.nix
+++ b/pkgs/by-name/on/onnxruntime-genai/package.nix
@@ -21,13 +21,14 @@
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
 , onnxruntime
+, onnxruntime-extensions
 , buildEnv
 , simdjson
 }@inputs:
 
 
 let
-  version = "0.2.0-rc4";
+  version = "0.4.0";
 
   stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
@@ -37,7 +38,12 @@ let
   cudaArchitectures = (builtins.map cudaPackages.cudaFlags.dropDot cudaCapabilities);
   cudaArchitecturesString = lib.strings.concatStringsSep ";" cudaArchitectures;
 
-  ort = buildEnv { name = "ort"; paths = [  onnxruntime  onnxruntime.dev ]; };
+  ort = buildEnv { name = "ort"; paths = [
+    onnxruntime
+    onnxruntime.dev
+    onnxruntime-extensions
+    onnxruntime-extensions.dev
+    ]; };
 in
 effectiveStdenv.mkDerivation rec {
   pname = "onnxruntime-genai";
@@ -47,7 +53,7 @@ effectiveStdenv.mkDerivation rec {
     owner = "microsoft";
     repo = "onnxruntime-genai";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BTVJSa4ltcy9sURQ/Q2ou9h3bLphh01va9bogoobxAs=";
+    hash = "sha256-Qegmt1RHaS8N342Dp0VFqUna12YfcWe47rxK//EVBOA=";
   };
 
   patches = [
@@ -57,6 +63,7 @@ effectiveStdenv.mkDerivation rec {
     # Context: we want the upstream to
     # - during nix build target directory doesn't have write permissions, so we do these actions in postBuild phase
     ./0001-dont-copy-files-into-wheel.patch
+    ./0002-update-link.patch
   ] ++ lib.optionals cudaSupport [
     # This patch is copied from onnxruntime main package
     # We apply the referenced 1064.patch ourselves to our nix dependency.
@@ -70,6 +77,7 @@ effectiveStdenv.mkDerivation rec {
     python3Packages.python
     protobuf_21
     ort
+    onnxruntime-extensions
     simdjson
   ] ++ lib.optionals pythonSupport (with python3Packages; [
     pip
@@ -89,6 +97,7 @@ effectiveStdenv.mkDerivation rec {
     nlohmann_json
     microsoft-gsl
     ort
+    onnxruntime-extensions
   ] ++ lib.optionals pythonSupport (with python3Packages; [
     numpy
     pybind11
@@ -126,12 +135,13 @@ effectiveStdenv.mkDerivation rec {
     "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
     "-DFETCHCONTENT_QUIET=OFF"
     "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
-    "-DBUILD_WHEEL=${if pythonSupport then "ON" else "OFF"}"
+    "-DENABLE_MODEL_BENCHMARK=OFF"
+    "-DENABLE_TESTS=OFF"
+    "-DENABLE_PYTHON=${if pythonSupport then "ON" else "OFF"}"
     "-DUSE_DML=OFF"
+    "-DUSE_ROCM=OFF"
     "-DORT_HOME=${ort}"
     (lib.cmakeBool "USE_CUDA" cudaSupport)
-    "-DFETCHCONTENT_SOURCE_DIR_SIMDJSON=${simdjson.src}"
-    "-DFETCHCONTENT_SOURCE_DIR_GSL=${microsoft-gsl.src}"
     "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
   ]
   ++ lib.optionals cudaSupport [
@@ -165,8 +175,9 @@ effectiveStdenv.mkDerivation rec {
   postBuild = lib.optionalString pythonSupport ''
     cd wheel
     chmod +w onnxruntime_genai
-    cp ../src/python/onnxruntime_genai.cpython-311-x86_64-linux-gnu.so onnxruntime_genai/
+    cp ../src/python/onnxruntime_genai.cpython-312-x86_64-linux-gnu.so onnxruntime_genai/
     cp $src/ThirdPartyNotices.txt onnxruntime_genai/
+    cp $src/src/python/package_description.md package_description.md
     ${python3Packages.python.interpreter} setup.py bdist_wheel
     cd ..
   '';
