From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpvScripts.vr-reversal: convert to buildLua
Date: Sun, 09 Mar 2025 17:15:58 +0000
Message-ID: <388475.patch.f7685d7b927d@nixpkgs.nixlore.dev>
In-Reply-To: <388475@nixpkgs.nixlore.dev>
References: <388475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388475/commits/f7685d7b927d8179ea11ebeeeb384d4b36606f1c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/mpv/scripts/vr-reversal.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/vr-reversal.nix b/pkgs/applications/video/mpv/scripts/vr-reversal.nix
index 6fb91e9ad780..362901869d40 100644
--- a/pkgs/applications/video/mpv/scripts/vr-reversal.nix
+++ b/pkgs/applications/video/mpv/scripts/vr-reversal.nix
@@ -1,42 +1,34 @@
 {
   lib,
-  stdenvNoCC,
+  buildLua,
   fetchFromGitHub,
   gitUpdater,
   ffmpeg,
 }:
 
-stdenvNoCC.mkDerivation rec {
+buildLua rec {
   pname = "vr-reversal";
   version = "1.1";
 
   src = fetchFromGitHub {
     owner = "dfaker";
-    repo = pname;
+    repo = "vr-reversal";
     rev = "v${version}";
     sha256 = "1wn2ngcvn7wcsl3kmj782x5q9130qw951lj6ilrkafp6q6zscpqr";
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  dontBuild = true;
-
   # reset_rot is only available in ffmpeg 5.0, see 5bcc61ce87922ecccaaa0bd303a7e195929859a8
   postPatch = lib.optionalString (lib.versionOlder ffmpeg.version "5.0") ''
     substituteInPlace 360plugin.lua --replace-fail ":reset_rot=1:" ":"
   '';
 
-  installPhase = ''
-    mkdir -p $out/share/mpv/scripts
-    cp -r 360plugin.lua $out/share/mpv/scripts/
-  '';
-
   passthru.scriptName = "360plugin.lua";
 
   meta = with lib; {
     description = "Script for mpv to play VR video with optional saving of head tracking data";
     homepage = "https://github.com/dfaker/VR-reversal";
     license = licenses.unlicense;
-    platforms = platforms.all;
     maintainers = with maintainers; [ schnusch ];
   };
 }
