From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaultwarden.webvault: 2024.6.2b -> 2024.6.2c
Date: Sun, 01 Sep 2024 06:49:13 +0000
Message-ID: <338753.patch.27cf88273b9f@nixpkgs.nixlore.dev>
In-Reply-To: <338753@nixpkgs.nixlore.dev>
References: <338753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338753/commits/27cf88273b9fbbdd1bc2fbe6ac89e8cc9e238cb7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dani-garcia/bw_web_builds/releases/tag/v2024.6.2c
---
 pkgs/tools/security/vaultwarden/webvault.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
index a20ce16cec5c..c4d881373fa2 100644
--- a/pkgs/tools/security/vaultwarden/webvault.nix
+++ b/pkgs/tools/security/vaultwarden/webvault.nix
@@ -3,18 +3,20 @@
 , fetchFromGitHub
 , git
 , nixosTests
-, python311
+, python3
 , vaultwarden
 }:
 
 let
-  version = "2024.6.2b";
+  version = "2024.6.2c";
+
+  suffix = lib.head (lib.match "[0-9.]*([a-z]*)" version);
 
   bw_web_builds = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "bw_web_builds";
     rev = "v${version}";
-    hash = "sha256-Gcn/TOXdhMqGq4NTCPQTTEvN5rOQS3LImPUYBsv8de8=";
+    hash = "sha256-Gd8yQx9j6ieUvaM6IPSELNRy83y0cBkBwLYMqk8OIjU=";
   };
 
 in buildNpmPackage rec {
@@ -24,7 +26,7 @@ in buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
-    rev = "web-v${lib.removeSuffix "b" version}";
+    rev = "web-v${lib.removeSuffix suffix version}";
     hash = "sha256-HMQ0oQ04WkLlUgsYt6ZpcziDq05mnSA0+VnJCpteceg=";
   };
 
@@ -37,8 +39,7 @@ in buildNpmPackage rec {
   '';
 
   nativeBuildInputs = [
-    # signalr through gyp wants to import distutils
-    python311
+    (python3.withPackages (ps: [ ps.setuptools ]))
   ];
 
   makeCacheWritable = true;
