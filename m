From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpvScripts.autosubsync-mpv: alass -> ffsubsync
Date: Sat, 25 Jan 2025 10:23:24 +0000
Message-ID: <376639.patch.226760babe7f@nixpkgs.nixlore.dev>
In-Reply-To: <376639@nixpkgs.nixlore.dev>
References: <376639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376639/commits/226760babe7f2f405ac95cb5c28ec50452b2f3ec
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alass is going to be removed for being abandoned upstream.
---
 pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
index d162da18c018..ac2876055890 100644
--- a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
+++ b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildLua,
-  alass,
+  ffsubsync,
 }:
 
 buildLua {
@@ -20,9 +20,9 @@ buildLua {
   patchPhase = ''
     runHook prePatch
     substituteInPlace autosubsync.lua                                            \
-      --replace-warn 'alass_path = ""' 'alass_path = "${alass}/bin/alass-cli"'   \
-      --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "alass"' \
-      --replace-warn 'altsub_subsync_tool = "ask"' 'altsub_subsync_tool = "alass"'
+      --replace-warn 'ffsubsync_path = ""' 'ffsubsync_path = "${lib.getExe ffsubsync}"'   \
+      --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "ffsubsync"' \
+      --replace-warn 'altsub_subsync_tool = "ask"' 'altsub_subsync_tool = "ffsubsync"'
     runHook postPatch
   '';
 
