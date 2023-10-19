From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] aws-c-mqtt: 0.8.14 -> 0.9.7
Date: Thu, 19 Oct 2023 13:14:21 +0000
Message-ID: <262060.patch.0a9d6a48eced@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/0a9d6a48ecedcd2716f7a3fb6b3ecf368fc099bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-mqtt/compare/refs/tags/v0.8.14...v0.9.7

Changelog: https://github.com/awslabs/aws-c-mqtt/releases/tag/v0.9.7
---
 pkgs/development/libraries/aws-c-mqtt/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-mqtt/default.nix b/pkgs/development/libraries/aws-c-mqtt/default.nix
index 082887ee3a3d..8b5b010269d7 100644
--- a/pkgs/development/libraries/aws-c-mqtt/default.nix
+++ b/pkgs/development/libraries/aws-c-mqtt/default.nix
@@ -1,25 +1,25 @@
 { lib
 , stdenv
-, fetchFromGitHub
 , aws-c-cal
 , aws-c-common
 , aws-c-compression
 , aws-c-http
 , aws-c-io
 , cmake
+, fetchFromGitHub
 , nix
 , s2n-tls
 }:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-mqtt";
-  version = "0.8.14";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-mqtt";
-    rev = "v${version}";
-    sha256 = "sha256-LPhd4ygh/3BtqDZwWtigXWUGZ0fzkcWkFl6dpJIspow=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5I9tQ/KGy6hulzc3ZWclDRP3gCvRDWR91YVqrGbt6hA=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C99 implementation of the MQTT 3.1.1 specification";
     homepage = "https://github.com/awslabs/aws-c-mqtt";
+    changelog = "https://github.com/awslabs/aws-c-mqtt/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ r-burns ];
