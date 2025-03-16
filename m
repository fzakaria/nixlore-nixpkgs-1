From: "Kimberly Swanson" <khswanson24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opentelemetry-cpp: add option to use STL
Date: Sun, 16 Mar 2025 20:29:49 +0000
Message-ID: <390485.patch.fbccaa295a2b@nixpkgs.nixlore.dev>
In-Reply-To: <390485@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485/commits/fbccaa295a2bdea6001eb23936655dc1c079afef
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 8d7640cb12b2..3bc63013eba3 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -10,8 +10,8 @@
   prometheus-cpp,
   nlohmann_json,
   nix-update-script,
+  cxxStandard ? null,
 }:
-
 let
   opentelemetry-proto = fetchFromGitHub {
     owner = "open-telemetry";
@@ -53,17 +53,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DWITH_OTLP_HTTP=ON"
-    "-DWITH_OTLP_GRPC=ON"
-    "-DWITH_ABSEIL=ON"
-    "-DWITH_PROMETHEUS=ON"
-    "-DWITH_ELASTICSEARCH=ON"
-    "-DWITH_ZIPKIN=ON"
-    "-DWITH_BENCHMARK=OFF"
-    "-DOTELCPP_PROTO_PATH=${opentelemetry-proto}"
-  ];
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=ON"
+      "-DWITH_OTLP_HTTP=ON"
+      "-DWITH_OTLP_GRPC=ON"
+      "-DWITH_ABSEIL=ON"
+      "-DWITH_PROMETHEUS=ON"
+      "-DWITH_ELASTICSEARCH=ON"
+      "-DWITH_ZIPKIN=ON"
+      "-DWITH_BENCHMARK=OFF"
+      "-DOTELCPP_PROTO_PATH=${opentelemetry-proto}"
+    ]
+    ++ lib.optionals (cxxStandard != null) [
+      "-DCMAKE_CXX_STANDARD=${cxxStandard}"
+      "-DWITH_STL=CXX${cxxStandard}"
+    ];
 
   outputs = [
     "out"
