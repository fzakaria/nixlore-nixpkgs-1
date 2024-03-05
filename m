From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libopus: add pkg-config tester
Date: Tue, 05 Mar 2024 00:26:07 +0000
Message-ID: <293360.patch.3e6487310ea0@nixpkgs.nixlore.dev>
In-Reply-To: <293360@nixpkgs.nixlore.dev>
References: <293360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293360/commits/3e6487310ea0aa2be7a0b83bb7c83a6d6188bc9e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index 8d062e7f1a37..cb5af8608507 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -12,6 +12,7 @@
 
 # tests
 , ffmpeg-headless
+, testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit ffmpeg-headless;
+
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "opus" ];
+    };
   };
 
   meta = with lib; {
