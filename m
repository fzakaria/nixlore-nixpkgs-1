From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] dmlive: format with nixfmt
Date: Thu, 07 Nov 2024 12:23:47 +0000
Message-ID: <354218.patch.bc420d3c1a3f@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/bc420d3c1a3f13d6c7d035b7e740619516eea68e
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmlive/package.nix | 43 +++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index bd01e1bcc4d2..1f6714afff20 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, makeWrapper
-, openssl
-, mpv
-, ffmpeg
-, nodejs
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  openssl,
+  mpv,
+  ffmpeg,
+  nodejs,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,18 +25,30 @@ rustPlatform.buildRustPackage rec {
 
   OPENSSL_NO_VENDOR = true;
 
-  nativeBuildInputs = [ pkg-config makeWrapper ];
-  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+  ];
 
   postInstall = ''
-    wrapProgram "$out/bin/dmlive" --prefix PATH : "${lib.makeBinPath [ mpv ffmpeg nodejs ]}"
+    wrapProgram "$out/bin/dmlive" --prefix PATH : "${
+      lib.makeBinPath [
+        mpv
+        ffmpeg
+        nodejs
+      ]
+    }"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Tool to play and record videos or live streams with danmaku";
     homepage = "https://github.com/THMonster/dmlive";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "dmlive";
-    maintainers = with maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 }
