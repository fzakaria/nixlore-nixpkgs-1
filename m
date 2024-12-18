From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] nextcloud: add ffmpeg to recognize for recognizing video and audio
Date: Wed, 18 Dec 2024 18:07:39 +0000
Message-ID: <366241.patch.c5c99e0b7860@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/c5c99e0b7860351315df179b2b3489226cae3b49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 526e09ab5669b0ba469edef471df263b08de3960)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 4fd2e734fac3..1f896fb8eef4 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -5,6 +5,7 @@
   nodejs,
   python311,
   util-linux,
+  ffmpeg,
   ...
 }:
 stdenv.mkDerivation rec {
@@ -58,6 +59,8 @@ stdenv.mkDerivation rec {
 
     # Skip trying to install it... (less warnings in the log)
     sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
+
+    ln -s ${ffmpeg}/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg
   '';
 
   buildInputs = [
