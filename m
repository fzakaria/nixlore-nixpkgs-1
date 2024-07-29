From: "Olmo Kramer" <olmo@olmail.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.encode: init at 0-unstable-2024-01-11
Date: Mon, 29 Jul 2024 22:02:05 +0000
Message-ID: <330944.patch.60c9ceb3e609@nixpkgs.nixlore.dev>
In-Reply-To: <330944@nixpkgs.nixlore.dev>
References: <330944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330944/commits/60c9ceb3e60910c0b94dc323f5838dfcdc330efc
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/default.nix  |  7 ++++++-
 pkgs/applications/video/mpv/scripts/occivink.nix | 10 ++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index 03b01f07fc22..af321e094b20 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -92,7 +92,12 @@ let
         autodeint
         autoload
         ;
-      inherit (callPackage ./occivink.nix { }) blacklistExtensions crop seekTo;
+      inherit (callPackage ./occivink.nix { })
+        blacklistExtensions
+        crop
+        encode
+        seekTo
+        ;
 
       buildLua = callPackage ./buildLua.nix { };
       autosubsync-mpv = callPackage ./autosubsync-mpv.nix { };
diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index 6b21f64bd0a3..b475c5d57570 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   unstableGitUpdater,
   buildLua,
+  ffmpeg,
 }:
 
 let
@@ -47,4 +48,13 @@ lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
   crop.meta.description = "Crop the current video in a visual manner.";
   seekTo.meta.description = "Mpv script for seeking to a specific position";
   blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension.";
+
+  encode = {
+    meta.description = "Make an extract of the video currently playing using ffmpeg.";
+
+    postPatch = ''
+      substituteInPlace scripts/encode.lua \
+          --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
+    '';
+  };
 }
