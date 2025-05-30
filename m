From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/74] valijson: run its real test suite against real nixpkgs deps
Date: Fri, 30 May 2025 07:00:27 +0000
Message-ID: <412266.patch.92d78aad18ef@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/92d78aad18efbc8ded29dae5053cfc174dd892cc
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valijson_BUILD_TESTS vendors jsoncpp/json11/yaml-cpp from git submodule
sources and unconditionally includes gtest/nlohmann-json/rapidjson/
picojson from thirdparty/ with no find_package() at all - no option
gating, no network fetch, just always-vendored. Point it at real
nixpkgs packages instead (new use-nixpkgs-test-deps.patch), including
the two that weren't packaged yet (json11, picojson - see previous
commit). Enables the Boost adapter too, since it's already a cheap,
ubiquitous nixpkgs dependency (2 more adapter tests); leaves Poco/Qt
unenabled as genuinely heavier for one adapter test each - find_package()
for both just fails quietly and the suite skips them, as upstream
intends. Also fetches the official JSON-Schema-Test-Suite fixtures
test_validator.cpp reads off disk at runtime, pinned to the exact
submodule commit the v1.1.3 tag records.

204/206 tests pass (2 pre-existing, unrelated std::regex-backtracking-
robustness skips).

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/va/valijson/package.nix          | 72 +++++++++++++++--
 .../va/valijson/use-nixpkgs-test-deps.patch   | 80 +++++++++++++++++++
 2 files changed, 146 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch

diff --git a/pkgs/by-name/va/valijson/package.nix b/pkgs/by-name/va/valijson/package.nix
index 029700436519..f04f33a13f81 100644
--- a/pkgs/by-name/va/valijson/package.nix
+++ b/pkgs/by-name/va/valijson/package.nix
@@ -3,9 +3,28 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  boost,
+  gtest,
+  json11,
+  jsoncpp,
+  nlohmann_json,
+  picojson,
+  rapidjson,
+  yaml-cpp,
   nix-update-script,
 }:
 
+let
+  # The official JSON-Schema-Test-Suite fixtures that tests/test_validator.cpp
+  # reads straight off disk, pinned to the exact submodule commit recorded by
+  # the v1.1.3 tag.
+  jsonSchemaTestSuiteSrc = fetchFromGitHub {
+    owner = "json-schema-org";
+    repo = "JSON-Schema-Test-Suite";
+    rev = "7ab81c077a6ff1bcf8d3c35b7209e1b402d465de";
+    hash = "sha256-7nGYkjQo6oq2oKd8ikyvxUrLAmRIHtl86mYM/2kny54=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "valijson";
   version = "1.1.3";
@@ -21,18 +40,59 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1bZPc+oSaKy7OuHqXDbswbVhNPm6273IeCh/Q48STZI=";
   };
 
-  # QtJsonAdapter's isInteger()/getInteger() use QJsonValue::toInt() (32-bit),
-  # so integral values outside int32 range (e.g. a uint32 CRC) either fail
-  # "type": "integer" schema checks or get silently truncated. Still present
-  # upstream as of this release. TODO: Upstream.
   patches = [
+    # QtJsonAdapter's isInteger()/getInteger() use QJsonValue::toInt()
+    # (32-bit), so integral values outside int32 range (e.g. a uint32 CRC)
+    # either fail "type": "integer" schema checks or get silently truncated.
+    # Still present upstream as of this release. TODO: Upstream.
     ./qtjson-adapter-int64.patch
+    # test_suite otherwise builds jsoncpp/yaml-cpp/json11 from vendored
+    # submodule sources and vendors its own gtest/nlohmann-json/rapidjson via
+    # thirdparty/ instead of find_package(); point it at the nixpkgs
+    # packages so the test suite doesn't need those submodules at all.
+    ./use-nixpkgs-test-deps.patch
   ];
 
-  nativeBuildInputs = [
-    cmake
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    mkdir -p thirdparty/JSON-Schema-Test-Suite
+    cp -r --no-preserve=mode,ownership ${jsonSchemaTestSuiteSrc}/. thirdparty/JSON-Schema-Test-Suite/
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "valijson_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  # boost is already cheap/ubiquitous in nixpkgs, so pull in the
+  # property_tree and boost.json adapter tests too. Poco and Qt are much
+  # heavier dependencies for what they'd add (one adapter test each), so
+  # those stay unexercised; find_package() for both just fails quietly
+  # (valijson_REQUIRE_ALL_ADAPTER_TESTS defaults off) and the test suite
+  # skips their adapters.
+  checkInputs = [
+    boost
+    gtest
+    json11
+    jsoncpp
+    nlohmann_json
+    picojson
+    rapidjson
+    yaml-cpp
+  ];
+
+  # Upstream's test_suite/test_rapidjson_crt_allocator executables aren't
+  # wired up to CTest (no enable_testing()/add_test() anywhere), so run them
+  # directly.
+  checkPhase = ''
+    runHook preCheck
+    ./test_suite
+    ./test_rapidjson_crt_allocator
+    runHook postCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch b/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch
new file mode 100644
index 000000000000..b38952776e7e
--- /dev/null
+++ b/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch
@@ -0,0 +1,80 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -102,59 +102,20 @@ if(Qt${QT_VERSION_MAJOR}Core_FOUND)
+     set(valijson_QT_CORE_TARGET Qt${QT_VERSION_MAJOR}::Core)
+ endif()
+ 
+-# jsoncpp library
+-add_library(jsoncpp
+-    thirdparty/jsoncpp/src/lib_json/json_reader.cpp
+-    thirdparty/jsoncpp/src/lib_json/json_value.cpp
+-    thirdparty/jsoncpp/src/lib_json/json_writer.cpp
+-)
+-
+-target_include_directories(jsoncpp SYSTEM PRIVATE thirdparty/jsoncpp/include)
+-set_target_properties(jsoncpp PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/jsoncpp)
+-
+-add_library(json11
+-    thirdparty/json11/json11.cpp
+-)
+-
+-target_include_directories(json11 SYSTEM PRIVATE thirdparty/json11)
+-if(MSVC)
+-    target_compile_options(json11 PRIVATE /FIcstdint)
+-else()
+-    target_compile_options(json11 PRIVATE
+-        -include cstdint
+-        $<$<CXX_COMPILER_ID:Clang,AppleClang>:-Wno-unqualified-std-cast-call>
+-    )
+-endif()
+-set_target_properties(json11 PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/json11)
+-
+-# yaml-cpp library
+-file(GLOB yamlcpp_SOURCES "thirdparty/yaml-cpp/src/*.cpp")
+-add_library(yamlcpp ${yamlcpp_SOURCES})
+-
+-target_include_directories(yamlcpp SYSTEM PRIVATE thirdparty/yamlcpp/include)
+-set_target_properties(yamlcpp PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/yamlcpp)
+-
+-# Not all of these are required for examples build it doesn't hurt to include them
+-include_directories(include SYSTEM
+-    thirdparty/googletest/include
+-    thirdparty/json11
+-    thirdparty/jsoncpp/include
+-    thirdparty/rapidjson/include
+-    thirdparty/picojson
+-    thirdparty/nlohmann-json/include
+-    thirdparty/yaml-cpp/include
+-)
++include_directories(include SYSTEM)
+ 
+ if(valijson_BUILD_TESTS)
+     if(NOT valijson_EXCLUDE_BOOST)
+         find_package(Boost)
+     endif()
+ 
+-    # Build local gtest
+-    set(gtest_force_shared_crt ON)
+-    option(BUILD_GMOCK FALSE)
+-    option(INSTALL_GTEST FALSE)
+-    add_subdirectory(thirdparty/googletest)
++    find_package(GTest REQUIRED)
++    find_package(jsoncpp REQUIRED)
++    find_package(yaml-cpp REQUIRED)
++    find_package(nlohmann_json REQUIRED)
++    find_package(RapidJSON REQUIRED)
++    find_package(json11 REQUIRED)
++    find_package(picojson REQUIRED)
+ 
+     set(TEST_SOURCES
+         tests/test_adapter_comparison.cpp
+@@ -178,7 +139,7 @@ if(valijson_BUILD_TESTS)
+         tests/test_utf8_utils.cpp
+     )
+ 
+-    set(TEST_LIBS gtest_main jsoncpp json11 yamlcpp)
++    set(TEST_LIBS GTest::gtest_main JsonCpp::JsonCpp json11::json11 picojson::picojson yaml-cpp::yaml-cpp nlohmann_json::nlohmann_json RapidJSON)
+ 
+     if(Boost_FOUND)
+         include_directories(${Boost_INCLUDE_DIRS})
