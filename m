From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] aws-c-s3: 0.3.18 -> 0.3.18
Date: Thu, 19 Oct 2023 13:14:22 +0000
Message-ID: <262060.patch.7e28ce391083@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/7e28ce391083613c6d0c4039bbca05fd78566e72
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-s3/compare/refs/tags/v0.3.18...v0.3.18

Changelog: https://github.com/awslabs/aws-c-s3/releases/tag/v0.3.18
---
 pkgs/development/libraries/aws-c-s3/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-s3/default.nix b/pkgs/development/libraries/aws-c-s3/default.nix
index ca07b930109e..cacd1a5fe2b2 100644
--- a/pkgs/development/libraries/aws-c-s3/default.nix
+++ b/pkgs/development/libraries/aws-c-s3/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv
-, fetchFromGitHub
+{ lib
+, stdenv
 , aws-c-auth
 , aws-c-cal
 , aws-c-common
@@ -8,19 +8,20 @@
 , aws-c-io
 , aws-checksums
 , cmake
+, fetchFromGitHub
 , nix
 , s2n-tls
 }:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-s3";
-  version = "0.3.13";
+  version = "0.3.18";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-s3";
-    rev = "v${version}";
-    sha256 = "sha256-SXMDyzQ8hjPx9q9GhE11lYjj3IZY35mvUWELlYQmgGU=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jJSQ8q/oPul3cQxqM/4BV7Xa+rLDdqvO8Ke32kXdAtQ=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C99 library implementation for communicating with the S3 service";
     homepage = "https://github.com/awslabs/aws-c-s3";
+    changelog = "https://github.com/awslabs/aws-c-s3/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ r-burns ];
     mainProgram = "s3";
