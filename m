From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! mpvScripts: handle grouping scripts in attrsets/scopes
Date: Wed, 27 Nov 2024 17:18:15 +0000
Message-ID: <359625.patch.35d3c4f5b0fe@nixpkgs.nixlore.dev>
In-Reply-To: <359625@nixpkgs.nixlore.dev>
References: <359625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359625/commits/35d3c4f5b0fed7b5a3adad4758e01c6e8280e254
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index 7d36faaac114..931366155b33 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -85,10 +85,8 @@ let
     let
       inherit (self) callPackage;
     in
-    lib.mapAttrsRecursiveCond
-      (x: x.recurseForDerivations or false)
-      addTests
-      (lib.recurseIntoAttrs {
+    lib.mapAttrsRecursiveCond (x: x.recurseForDerivations or false) addTests (
+      lib.recurseIntoAttrs {
         inherit (callPackage ./mpv.nix { })
           acompressor
           autocrop
@@ -142,7 +140,8 @@ let
         webtorrent-mpv-hook = callPackage ./webtorrent-mpv-hook.nix { };
         youtube-chat = callPackage ./youtube-chat.nix { };
         youtube-upnext = callPackage ./youtube-upnext.nix { };
-      });
+      }
+    );
 
   aliases = {
     youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
