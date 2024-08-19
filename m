From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] octoprint: remove ffmpeg patch
Date: Mon, 19 Aug 2024 14:15:47 +0000
Message-ID: <335827.patch.20fe7db66a16@nixpkgs.nixlore.dev>
In-Reply-To: <335827@nixpkgs.nixlore.dev>
References: <335827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335827/commits/20fe7db66a16f96099e53b8d60828442250cab9d
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg is only used for timelapses which will just be disabled if the
options isn't set. Additionally this allows people to ship their own
ffmpeg.
---
 pkgs/by-name/oc/octoprint/ffmpeg-path.patch | 22 ---------------------
 pkgs/by-name/oc/octoprint/package.nix       |  7 +------
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/oc/octoprint/ffmpeg-path.patch

diff --git a/pkgs/by-name/oc/octoprint/ffmpeg-path.patch b/pkgs/by-name/oc/octoprint/ffmpeg-path.patch
deleted file mode 100644
index 2e7c7dbe0642..000000000000
--- a/pkgs/by-name/oc/octoprint/ffmpeg-path.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/octoprint/server/api/settings.py b/src/octoprint/server/api/settings.py
-index c3e6cea10..ced2f8fa0 100644
---- a/src/octoprint/server/api/settings.py
-+++ b/src/octoprint/server/api/settings.py
-@@ -130,7 +130,7 @@ data["webcam"] = {
-             "webcamEnabled": s.getBoolean(["webcam", "webcamEnabled"]),
-             "snapshotTimeout": s.getInt(["webcam", "snapshotTimeout"]),
-             "timelapseEnabled": s.getBoolean(["webcam", "timelapseEnabled"]),
--            "ffmpegPath": s.get(["webcam", "ffmpeg"]),
-+            "ffmpegPath": "@ffmpeg@",
-             "ffmpegCommandline": s.get(["webcam", "ffmpegCommandline"]),
-             "bitrate": s.get(["webcam", "bitrate"]),
-             "ffmpegThreads": s.get(["webcam", "ffmpegThreads"]),
-@@ -548,8 +548,6 @@ def _saveSettings(data):
-                 ["webcam", "snapshotSslValidation"],
-                 data["webcam"]["snapshotSslValidation"],
-             )
--        if "ffmpegPath" in data["webcam"]:
--            s.set(["webcam", "ffmpeg"], data["webcam"]["ffmpegPath"])
-         if "ffmpegCommandline" in data["webcam"]:
-             commandline = data["webcam"]["ffmpegCommandline"]
-             if not all(
diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 3d74b0a2e0b8..7d9aff09d82d 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -1,5 +1,4 @@
 {
-  pkgs,
   stdenv,
   callPackage,
   lib,
@@ -168,11 +167,6 @@ let
             (replaceVars ./pip-path.patch {
               pip = "${self.pip}/bin/pip";
             })
-
-            # hardcore path to ffmpeg and hide related settings
-            (replaceVars ./ffmpeg-path.patch {
-              ffmpeg = "${pkgs.ffmpeg}/bin/ffmpeg";
-            })
           ];
 
           postPatch =
@@ -234,6 +228,7 @@ let
               abbradar
               WhittlesJr
               gador
+              patrickdag
             ];
           };
         };
