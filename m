From: "Olmo Kramer" <olmo@olmail.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpvScripts.crop: init at 0-unstable-2024-01-11
Date: Mon, 29 Jul 2024 22:02:04 +0000
Message-ID: <330944.patch.1aea8cb8347d@nixpkgs.nixlore.dev>
In-Reply-To: <330944@nixpkgs.nixlore.dev>
References: <330944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330944/commits/1aea8cb8347d5d3c1e6fb00a54022b5a3b1be73f
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/default.nix  | 2 +-
 pkgs/applications/video/mpv/scripts/occivink.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index c9e433e6fe00..03b01f07fc22 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -92,7 +92,7 @@ let
         autodeint
         autoload
         ;
-      inherit (callPackage ./occivink.nix { }) blacklistExtensions seekTo;
+      inherit (callPackage ./occivink.nix { }) blacklistExtensions crop seekTo;
 
       buildLua = callPackage ./buildLua.nix { };
       autosubsync-mpv = callPackage ./autosubsync-mpv.nix { };
diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index 948a90c0d89b..6b21f64bd0a3 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -44,6 +44,7 @@ in
 lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
 
   # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
+  crop.meta.description = "Crop the current video in a visual manner.";
   seekTo.meta.description = "Mpv script for seeking to a specific position";
   blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension.";
 }
