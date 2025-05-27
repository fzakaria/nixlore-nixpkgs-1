From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.easycrop: init at 0-unstable-2018-01-24
Date: Tue, 27 May 2025 17:05:02 +0000
Message-ID: <411289.r2871886948@nixpkgs.nixlore.dev>
In-Reply-To: <411289@nixpkgs.nixlore.dev>
References: <411289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411289#pullrequestreview-2871886948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I furnished both `meta.description` and `meta.longDescription` and also tested the `unstableGitUpdater` which pointed to `2018-01-24` instead of `2018-01-23`.

I also tested it working on a youtube video I downloaded, it successfully cropped the video, so I can +1 on functionality of the program.

```patch
diff --git a/pkgs/applications/video/mpv/scripts/easycrop.nix b/pkgs/applications/video/mpv/scripts/easycrop.nix
index 86b039bd64f1..1ed3d648cb2d 100644
--- a/pkgs/applications/video/mpv/scripts/easycrop.nix
+++ b/pkgs/applications/video/mpv/scripts/easycrop.nix
@@ -7,7 +7,7 @@
 
 buildLua {
   pname = "easycrop";
-  version = "0-unstable-2018-01-23";
+  version = "0-unstable-2018-01-24";
 
   src = fetchFromGitHub {
     owner = "aidanholm";
@@ -21,7 +21,21 @@ buildLua {
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
-    description = "Simple mpv script for manually cropping videos";
+    description = "Manually crop videos during playback in mpv";
+    longDescription = ''
+      A simple mpv script for manually cropping videos with ease.
+
+      - Works during video playback
+      - No need to re-encode or modify video files
+
+      Press "c" to begin cropping. Click at one corner of the desired
+      cropping rectangle, and click a second time at the opposite
+      corner; the video will be cropped immediately. Pressing "c" again
+      will undo the current crop.
+
+      If you wish to use a key other than "c" to crop, the keybind
+      `easy_crop` can be changed.
+    '';
     homepage = "https://github.com/aidanholm/mpv-easycrop";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
```
