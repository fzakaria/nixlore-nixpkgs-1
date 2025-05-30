From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/74] valijson: exclude json11 from the test suite entirely
Date: Fri, 30 May 2025 07:00:33 +0000
Message-ID: <412266.patch.b8dcc757b9a8@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/b8dcc757b9a89c8f65bcca2b8b72c1ded2ab6f49
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropbox/json11 is archived upstream (frozen since 2020), so stop
building/testing against it. Upstream merged a
valijson_EXCLUDE_JSON11 option for exactly this
(tristanpenman/valijson#259) - adopted here, re-derived against this
release's v1.1.3 pin since the real merge-commit diff doesn't apply
as-is (an unrelated intervening commit shifted its context).

As merged, that option only gates json11's own CMake build/link -
three test files still unconditionally #include its adapter headers,
so turning the option on breaks the build. Also gates those (upstream
fix still to be opened).

use-nixpkgs-test-deps.patch no longer needs its own find_package(json11)
wiring now that upstream's own option supersedes it, so drops that and
the now-unused json11 checkInput.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/va/valijson/json11-exclude.patch | 247 ++++++++++++++++++
 pkgs/by-name/va/valijson/package.nix          |  20 +-
 .../va/valijson/use-nixpkgs-test-deps.patch   |  36 +--
 3 files changed, 277 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/va/valijson/json11-exclude.patch

diff --git a/pkgs/by-name/va/valijson/json11-exclude.patch b/pkgs/by-name/va/valijson/json11-exclude.patch
new file mode 100644
index 000000000000..1c17114d05d4
--- /dev/null
+++ b/pkgs/by-name/va/valijson/json11-exclude.patch
@@ -0,0 +1,247 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 0c651b7..4ef59c6 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -14,6 +14,7 @@ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
+ option(valijson_BUILD_EXAMPLES "Build valijson examples." FALSE)
+ option(valijson_BUILD_TESTS "Build valijson test suite." FALSE)
+ option(valijson_EXCLUDE_BOOST "Exclude Boost when building test suite." FALSE)
++option(valijson_EXCLUDE_JSON11 "Exclude json11 when building test suite (json11 is archived upstream)." FALSE)
+ option(valijson_REQUIRE_ALL_ADAPTER_TESTS "Fail configuration when optional adapter test dependencies are unavailable." FALSE)
+ option(valijson_USE_FAST_FLOAT "Use the vendored fast_float library for string-to-double conversions." FALSE)
+ option(valijson_USE_EXCEPTIONS "Use exceptions in valijson and included libs." TRUE)
+@@ -112,20 +113,22 @@ add_library(jsoncpp
+ target_include_directories(jsoncpp SYSTEM PRIVATE thirdparty/jsoncpp/include)
+ set_target_properties(jsoncpp PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/jsoncpp)
+ 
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
++if(NOT valijson_EXCLUDE_JSON11)
++    add_library(json11
++        thirdparty/json11/json11.cpp
+     )
++
++    target_include_directories(json11 SYSTEM PRIVATE thirdparty/json11)
++    if(MSVC)
++        target_compile_options(json11 PRIVATE /FIcstdint)
++    else()
++        target_compile_options(json11 PRIVATE
++            -include cstdint
++            $<$<CXX_COMPILER_ID:Clang,AppleClang>:-Wno-unqualified-std-cast-call>
++        )
++    endif()
++    set_target_properties(json11 PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/json11)
+ endif()
+-set_target_properties(json11 PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/json11)
+ 
+ # yaml-cpp library
+ file(GLOB yamlcpp_SOURCES "thirdparty/yaml-cpp/src/*.cpp")
+@@ -164,7 +167,6 @@ if(valijson_BUILD_TESTS)
+         tests/test_fetch_relative_uri_document_callback.cpp
+         tests/test_fetch_urn_document_callback.cpp
+         tests/test_json_pointer.cpp
+-        tests/test_json11_adapter.cpp
+         tests/test_jsoncpp_adapter.cpp
+         tests/test_nlohmann_json_adapter.cpp
+         tests/test_rapidjson_adapter.cpp
+@@ -178,7 +180,15 @@ if(valijson_BUILD_TESTS)
+         tests/test_utf8_utils.cpp
+     )
+ 
+-    set(TEST_LIBS gtest_main jsoncpp json11 yamlcpp)
++    set(TEST_LIBS gtest_main jsoncpp yamlcpp)
++
++    if(NOT valijson_EXCLUDE_JSON11)
++        list(APPEND TEST_SOURCES tests/test_json11_adapter.cpp)
++        list(APPEND TEST_LIBS json11)
++    elseif(valijson_REQUIRE_ALL_ADAPTER_TESTS)
++        message(FATAL_ERROR
++            "json11 is required when valijson_REQUIRE_ALL_ADAPTER_TESTS is enabled.")
++    endif()
+ 
+     if(Boost_FOUND)
+         include_directories(${Boost_INCLUDE_DIRS})
+@@ -277,6 +287,10 @@ if(valijson_BUILD_TESTS)
+         target_compile_definitions(test_suite PRIVATE "VALIJSON_BUILD_QT_ADAPTER")
+     endif()
+ 
++    if(NOT valijson_EXCLUDE_JSON11)
++        target_compile_definitions(test_suite PRIVATE "VALIJSON_BUILD_JSON11_ADAPTER")
++    endif()
++
+     target_link_libraries(test_suite ${TEST_LIBS} ${Boost_LIBRARIES})
+ endif()
+ 
+diff --git a/tests/test_adapter_comparison.cpp b/tests/test_adapter_comparison.cpp
+index cded0b6..a7f52fa 100644
+--- a/tests/test_adapter_comparison.cpp
++++ b/tests/test_adapter_comparison.cpp
+@@ -8,13 +8,17 @@
+ 
+ #include <gtest/gtest.h>
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/json11_adapter.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/jsoncpp_adapter.hpp>
+ #include <valijson/adapters/nlohmann_json_adapter.hpp>
+ #include <valijson/adapters/picojson_adapter.hpp>
+ #include <valijson/adapters/rapidjson_adapter.hpp>
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/json11_utils.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/jsoncpp_utils.hpp>
+ #include <valijson/utils/nlohmann_json_utils.hpp>
+ #include <valijson/utils/picojson_utils.hpp>
+@@ -345,6 +349,8 @@ TEST_F(TestAdapterComparison, RapidJsonCrtAllocVsRapidJsonCrtAlloc)
+ // Json11Adapter vs X
+ // ------------------------------------------------------------------------------------------------
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, Json11VsJson11)
+ {
+     testComparison<
+@@ -405,6 +411,8 @@ TEST_F(TestAdapterComparison, Json11VsPropertyTree)
+ 
+ #endif // VALIJSON_BUILD_BOOST_PROPERTY_TREE_ADAPTER
+ 
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
++
+ //
+ // NlohmannJsonAdapter vs X
+ // ------------------------------------------------------------------------------------------------
+@@ -415,6 +423,8 @@ TEST_F(TestAdapterComparison, NlohmannJsonVsNlohmannJson) {
+         valijson::adapters::NlohmannJsonAdapter>();
+ }
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, NlohmannJsonVsJson11)
+ {
+     testComparison<
+@@ -422,6 +432,8 @@ TEST_F(TestAdapterComparison, NlohmannJsonVsJson11)
+             valijson::adapters::Json11Adapter>();
+ }
+ 
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, NlohmannJsonVsJsonCpp)
+ {
+     testComparison<
+@@ -600,6 +612,8 @@ TEST_F(TestAdapterComparison, QtVariantVsPropertyTree)
+ 
+ #endif // VALIJSON_BUILD_BOOST_PROPERTY_TREE_ADAPTER
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, QtJsonVsJson11)
+ {
+     testComparison<
+@@ -607,6 +621,8 @@ TEST_F(TestAdapterComparison, QtJsonVsJson11)
+             valijson::adapters::Json11Adapter>();
+ }
+ 
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, QtJsonVsNlohmannJson)
+ {
+     testComparison<
+@@ -615,6 +631,8 @@ TEST_F(TestAdapterComparison, QtJsonVsNlohmannJson)
+ }
+ 
+ #ifdef VALIJSON_BUILD_QVARIANT_ADAPTER
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, QtVariantVsJson11)
+ {
+     testComparison<
+@@ -622,6 +640,8 @@ TEST_F(TestAdapterComparison, QtVariantVsJson11)
+             valijson::adapters::Json11Adapter>();
+ }
+ 
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, QtVariantVsNlohmannJson)
+ {
+     testComparison<
+@@ -697,6 +717,8 @@ TEST_F(TestAdapterComparison, PocoJsonVsPropertyTree)
+ 
+ #endif // VALIJSON_BUILD_BOOST_PROPERTY_TREE_ADAPTER
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, PocoJsonVsJson11)
+ {
+     testComparison<
+@@ -704,6 +726,8 @@ TEST_F(TestAdapterComparison, PocoJsonVsJson11)
+             valijson::adapters::Json11Adapter>();
+ }
+ 
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
++
+ TEST_F(TestAdapterComparison, PocoJsonVsNlohmannJsonAdapter)
+ {
+     testComparison<
+diff --git a/tests/test_validator.cpp b/tests/test_validator.cpp
+index ab6fe99..ea3e30f 100644
+--- a/tests/test_validator.cpp
++++ b/tests/test_validator.cpp
+@@ -13,12 +13,16 @@
+ 
+ #include <gtest/gtest.h>
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/json11_adapter.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/jsoncpp_adapter.hpp>
+ #include <valijson/adapters/rapidjson_adapter.hpp>
+ #include <valijson/adapters/picojson_adapter.hpp>
+ #include <valijson/adapters/nlohmann_json_adapter.hpp>
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/json11_utils.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/jsoncpp_utils.hpp>
+ #include <valijson/utils/picojson_utils.hpp>
+ #include <valijson/utils/rapidjson_utils.hpp>
+@@ -187,7 +191,9 @@ protected:
+                          const std::set<std::string> &skipCases =
+                                  std::set<std::string>())
+     {
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+         processTestFile<valijson::adapters::Json11Adapter>(testFile, version, skipCases);
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+         processTestFile<valijson::adapters::JsonCppAdapter>(testFile, version, skipCases);
+         processTestFile<valijson::adapters::RapidJsonAdapter>(testFile, version, skipCases);
+         processTestFile<valijson::adapters::PicoJsonAdapter>(testFile, version, skipCases);
+diff --git a/tests/test_validator_with_custom_regular_expression_engine.cpp b/tests/test_validator_with_custom_regular_expression_engine.cpp
+index 42423c4..839f002 100644
+--- a/tests/test_validator_with_custom_regular_expression_engine.cpp
++++ b/tests/test_validator_with_custom_regular_expression_engine.cpp
+@@ -10,12 +10,16 @@
+ 
+ #include <gtest/gtest.h>
+ 
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/json11_adapter.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/adapters/jsoncpp_adapter.hpp>
+ #include <valijson/adapters/rapidjson_adapter.hpp>
+ #include <valijson/adapters/picojson_adapter.hpp>
+ #include <valijson/adapters/nlohmann_json_adapter.hpp>
++#ifdef VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/json11_utils.hpp>
++#endif // VALIJSON_BUILD_JSON11_ADAPTER
+ #include <valijson/utils/jsoncpp_utils.hpp>
+ #include <valijson/utils/picojson_utils.hpp>
+ #include <valijson/utils/rapidjson_utils.hpp>
diff --git a/pkgs/by-name/va/valijson/package.nix b/pkgs/by-name/va/valijson/package.nix
index 385efdfe8b2a..43be647745f7 100644
--- a/pkgs/by-name/va/valijson/package.nix
+++ b/pkgs/by-name/va/valijson/package.nix
@@ -5,7 +5,6 @@
   cmake,
   boost,
   gtest,
-  json11,
   jsoncpp,
   nlohmann_json,
   picojson,
@@ -47,8 +46,21 @@ stdenv.mkDerivation (finalAttrs: {
     # Still present upstream as of this release. Upstream PR:
     # https://github.com/tristanpenman/valijson/pull/258
     ./qtjson-adapter-int64.patch
-    # test_suite otherwise builds jsoncpp/yaml-cpp/json11 from vendored
-    # submodule sources and vendors its own gtest/nlohmann-json/rapidjson via
+    # dropbox/json11 has been archived since 2020, so skip building/testing
+    # against it entirely (valijson_EXCLUDE_JSON11 below). Mirrors upstream's
+    # merged fix (https://github.com/tristanpenman/valijson/pull/259),
+    # re-derived against this release's pin: the real merge-commit diff
+    # doesn't apply as-is, since an unrelated intervening commit
+    # (4f27726, "Support hostname format") shifted the context it expects.
+    # Also gates tests/test_adapter_comparison.cpp, tests/test_validator.cpp
+    # and tests/test_validator_with_custom_regular_expression_engine.cpp's
+    # own uses of the json11 adapter behind VALIJSON_BUILD_JSON11_ADAPTER -
+    # as merged, PR #259 leaves these three unconditional, so setting
+    # valijson_EXCLUDE_JSON11 breaks the build. Upstream PR for this part:
+    # TODO: Upstream
+    ./json11-exclude.patch
+    # test_suite otherwise builds jsoncpp/yaml-cpp from vendored submodule
+    # sources and vendors its own gtest/nlohmann-json/rapidjson/picojson via
     # thirdparty/ instead of find_package(); point it at the nixpkgs
     # packages so the test suite doesn't need those submodules at all.
     ./use-nixpkgs-test-deps.patch
@@ -65,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "valijson_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "valijson_EXCLUDE_JSON11" true)
   ];
 
   # boost is already cheap/ubiquitous in nixpkgs, so pull in the
@@ -76,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [
     boost
     gtest
-    json11
     jsoncpp
     nlohmann_json
     picojson
diff --git a/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch b/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch
index b38952776e7e..6b77ff992ab3 100644
--- a/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch
+++ b/pkgs/by-name/va/valijson/use-nixpkgs-test-deps.patch
@@ -1,7 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4ef59c6..6312975 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -102,59 +102,20 @@ if(Qt${QT_VERSION_MAJOR}Core_FOUND)
+@@ -103,16 +103,6 @@ if(Qt${QT_VERSION_MAJOR}Core_FOUND)
      set(valijson_QT_CORE_TARGET Qt${QT_VERSION_MAJOR}::Core)
  endif()
  
@@ -15,21 +16,13 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 -target_include_directories(jsoncpp SYSTEM PRIVATE thirdparty/jsoncpp/include)
 -set_target_properties(jsoncpp PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/jsoncpp)
 -
--add_library(json11
--    thirdparty/json11/json11.cpp
--)
--
--target_include_directories(json11 SYSTEM PRIVATE thirdparty/json11)
--if(MSVC)
--    target_compile_options(json11 PRIVATE /FIcstdint)
--else()
--    target_compile_options(json11 PRIVATE
--        -include cstdint
--        $<$<CXX_COMPILER_ID:Clang,AppleClang>:-Wno-unqualified-std-cast-call>
--    )
--endif()
--set_target_properties(json11 PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/json11)
--
+ if(NOT valijson_EXCLUDE_JSON11)
+     add_library(json11
+         thirdparty/json11/json11.cpp
+@@ -130,34 +120,19 @@ if(NOT valijson_EXCLUDE_JSON11)
+     set_target_properties(json11 PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}/thirdparty/json11)
+ endif()
+ 
 -# yaml-cpp library
 -file(GLOB yamlcpp_SOURCES "thirdparty/yaml-cpp/src/*.cpp")
 -add_library(yamlcpp ${yamlcpp_SOURCES})
@@ -64,17 +57,16 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 +    find_package(yaml-cpp REQUIRED)
 +    find_package(nlohmann_json REQUIRED)
 +    find_package(RapidJSON REQUIRED)
-+    find_package(json11 REQUIRED)
 +    find_package(picojson REQUIRED)
  
      set(TEST_SOURCES
          tests/test_adapter_comparison.cpp
-@@ -178,7 +139,7 @@ if(valijson_BUILD_TESTS)
+@@ -180,7 +155,7 @@ if(valijson_BUILD_TESTS)
          tests/test_utf8_utils.cpp
      )
  
--    set(TEST_LIBS gtest_main jsoncpp json11 yamlcpp)
-+    set(TEST_LIBS GTest::gtest_main JsonCpp::JsonCpp json11::json11 picojson::picojson yaml-cpp::yaml-cpp nlohmann_json::nlohmann_json RapidJSON)
+-    set(TEST_LIBS gtest_main jsoncpp yamlcpp)
++    set(TEST_LIBS GTest::gtest_main JsonCpp::JsonCpp picojson::picojson yaml-cpp::yaml-cpp nlohmann_json::nlohmann_json RapidJSON)
  
-     if(Boost_FOUND)
-         include_directories(${Boost_INCLUDE_DIRS})
+     if(NOT valijson_EXCLUDE_JSON11)
+         list(APPEND TEST_SOURCES tests/test_json11_adapter.cpp)
