From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-screenrec: pin ffmpeg 6
Date: Tue, 05 Nov 2024 12:27:42 +0000
Message-ID: <353815.patch.a36b4d9ac9e2@nixpkgs.nixlore.dev>
In-Reply-To: <353815@nixpkgs.nixlore.dev>
References: <353815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353815/commits/a36b4d9ac9e2f4c42b145685a31ac8b58776e8cb
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://github.com/NixOS/nixpkgs/issues/353777
---
 pkgs/tools/wayland/wl-screenrec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/wl-screenrec/default.nix b/pkgs/tools/wayland/wl-screenrec/default.nix
index 47fecd9850c8..5bba48bd9b46 100644
--- a/pkgs/tools/wayland/wl-screenrec/default.nix
+++ b/pkgs/tools/wayland/wl-screenrec/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , pkg-config
 , libdrm
-, ffmpeg
+, ffmpeg_6
 , wayland
 }:
 
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     wayland
     libdrm
-    ffmpeg
+    ffmpeg_6
   ];
 
   doCheck = false; # tests use host compositor, etc
