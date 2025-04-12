From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-cpp: pin protobuf_29
Date: Sat, 12 Apr 2025 21:02:48 +0000
Message-ID: <398211.patch.ace364b96d39@nixpkgs.nixlore.dev>
In-Reply-To: <398211@nixpkgs.nixlore.dev>
References: <398211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398211/commits/ace364b96d3976610959d52cbaf0bb62c067d297
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See upstream PR
https://github.com/googleapis/google-cloud-cpp/pull/14974
---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 26 ++++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index 3b8a0fe9f0f4..1f6c115e09ae 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -14,7 +14,8 @@
   nlohmann_json,
   openssl,
   pkg-config,
-  protobuf,
+  # upstream PR to update: https://github.com/googleapis/google-cloud-cpp/pull/14974
+  protobuf_29,
   pkgsBuildHost,
   # default list of APIs: https://github.com/googleapis/google-cloud-cpp/blob/v1.32.1/CMakeLists.txt#L173
   apis ? [ "*" ],
@@ -48,20 +49,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs =
-    [
-      cmake
-      ninja
-      pkg-config
-    ]
-    ++ lib.optionals (!doInstallCheck) [
-      # enable these dependencies when doInstallCheck is false because we're
-      # unconditionally building tests and benchmarks
-      #
-      # when doInstallCheck is true, these deps are added to nativeInstallCheckInputs
-      gbenchmark
-      gtest
-    ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     c-ares
@@ -70,7 +62,9 @@ stdenv.mkDerivation rec {
     grpc
     nlohmann_json
     openssl
-    protobuf
+    protobuf_29
+    gbenchmark
+    gtest
   ];
 
   doInstallCheck = true;
