From: "Kimberly Swanson" <khswanson24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opentelemetry-cpp: increased configurability of cmake options and dependencies
Date: Sun, 16 Mar 2025 20:29:50 +0000
Message-ID: <390485.patch.bffdfc23278c@nixpkgs.nixlore.dev>
In-Reply-To: <390485@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485/commits/bffdfc23278cd7e3310ea0ed962328d418abb620
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 3bc63013eba3..6f94f9aed6ad 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  abseil-cpp,
   cmake,
   gtest,
   protobuf,
@@ -11,6 +12,11 @@
   nlohmann_json,
   nix-update-script,
   cxxStandard ? null,
+  enableHttp ? false,
+  enableGrpc ? false,
+  enablePrometheus ? false,
+  enableElasticSearch ? false,
+  enableZipkin ? false,
 }:
 let
   opentelemetry-proto = fetchFromGitHub {
@@ -39,12 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
-    grpc
     nlohmann_json
-    prometheus-cpp
-    protobuf
   ];
 
+  propagatedBuildInputs =
+    [ abseil-cpp ]
+    ++
+    lib.optionals (enableGrpc || enableHttp) [ protobuf ]
+    ++ lib.optionals enableGrpc [
+      grpc
+    ]
+    ++ lib.optionals enablePrometheus [
+      prometheus-cpp
+    ];
+
   doCheck = true;
 
   checkInputs = [
@@ -55,19 +69,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags =
     [
-      "-DBUILD_SHARED_LIBS=ON"
-      "-DWITH_OTLP_HTTP=ON"
-      "-DWITH_OTLP_GRPC=ON"
-      "-DWITH_ABSEIL=ON"
-      "-DWITH_PROMETHEUS=ON"
-      "-DWITH_ELASTICSEARCH=ON"
-      "-DWITH_ZIPKIN=ON"
-      "-DWITH_BENCHMARK=OFF"
-      "-DOTELCPP_PROTO_PATH=${opentelemetry-proto}"
+      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+      (lib.cmakeBool "WITH_BENCHMARK" false)
+      (lib.cmakeBool "WITH_OTLP_HTTP" enableHttp)
+      (lib.cmakeBool "WITH_OTLP_GRPC" enableGrpc)
+      (lib.cmakeBool "WITH_PROMETHEUS" enablePrometheus)
+      (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
+      (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
+      (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
     ]
     ++ lib.optionals (cxxStandard != null) [
-      "-DCMAKE_CXX_STANDARD=${cxxStandard}"
-      "-DWITH_STL=CXX${cxxStandard}"
+      (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
+      (lib.cmakeFeature "WITH_STL" "CXX${cxxStandard}")
     ];
 
   outputs = [
