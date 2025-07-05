From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-cloud-cpp: 2.29.0 - 2.38.0
Date: Sat, 05 Jul 2025 14:34:32 +0000
Message-ID: <422721.patch.687dee38970a@nixpkgs.nixlore.dev>
In-Reply-To: <422721@nixpkgs.nixlore.dev>
References: <422721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422721/commits/687dee38970ab705d0f4cd537fd76f496cff3a41
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.30.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.31.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.32.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.33.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.34.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.35.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.36.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.37.0
https://github.com/googleapis/google-cloud-cpp/releases/tag/v2.38.0
---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index 1f6c115e09ae..13d04e8a2da9 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -14,8 +14,7 @@
   nlohmann_json,
   openssl,
   pkg-config,
-  # upstream PR to update: https://github.com/googleapis/google-cloud-cpp/pull/14974
-  protobuf_29,
+  protobuf_31,
   pkgsBuildHost,
   # default list of APIs: https://github.com/googleapis/google-cloud-cpp/blob/v1.32.1/CMakeLists.txt#L173
   apis ? [ "*" ],
@@ -23,24 +22,24 @@
 }:
 let
   # defined in cmake/GoogleapisConfig.cmake
-  googleapisRev = "6a474b31c53cc1797710206824a17b364a835d2d";
+  googleapisRev = "f01a17a560b4fbc888fd552c978f4e1f8614100b";
   googleapis = fetchFromGitHub {
     name = "googleapis-src";
     owner = "googleapis";
     repo = "googleapis";
     rev = googleapisRev;
-    hash = "sha256-t5oX6Gc1WSMSBDftXA9RZulckUenxOEHBYeq2qf8jnY=";
+    hash = "sha256-eJA3KM/CZMKTR3l6omPJkxqIBt75mSNsxHnoC+1T4gw=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "google-cloud-cpp";
-  version = "2.29.0";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-cpp";
     rev = "v${version}";
-    sha256 = "sha256-gCq8Uc+s/rnJWsGlI7f+tvAZHH8K69+H/leUOKE2GCY=";
+    sha256 = "sha256-TF3MLBmjUbKJkZVcaPXbagXrAs3eEhlNQBjYQf0VtT8=";
   };
 
   patches = [
@@ -62,7 +61,7 @@ stdenv.mkDerivation rec {
     grpc
     nlohmann_json
     openssl
-    protobuf_29
+    protobuf_31
     gbenchmark
     gtest
   ];
