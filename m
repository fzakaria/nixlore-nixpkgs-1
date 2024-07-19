From: "libewa" <libewa.git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tartube: replace youtube-dl with yt-dlp
Date: Fri, 19 Jul 2024 12:52:14 +0000
Message-ID: <328432.patch.32f6fbb950b2@nixpkgs.nixlore.dev>
In-Reply-To: <328432@nixpkgs.nixlore.dev>
References: <328432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328432/commits/32f6fbb950b20a0ba4c6824c89b8e514b4ea658f
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes NixOS#328418
---
 pkgs/applications/video/tartube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
index 057484d379e8..f2bd5cb1f92d 100644
--- a/pkgs/applications/video/tartube/default.nix
+++ b/pkgs/applications/video/tartube/default.nix
@@ -7,7 +7,7 @@
 , pango
 , python3Packages
 , wrapGAppsHook3
-, youtube-dl
+, yt-dlp
 , glib
 , ffmpeg
 , aria2
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ youtube-dl ]}"
+    "--prefix PATH : ${lib.makeBinPath [ yt-dlp ]}"
   ];
 
   meta = with lib; {
