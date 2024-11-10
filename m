From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ffmpeg: enable pixelutils when building avutil by default
Date: Sun, 10 Nov 2024 07:27:55 +0000
Message-ID: <354936.patch.69579a3097b6@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/69579a3097b6259639eec5ce181c328e8c8c55b2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/355077
---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 313a1066e4f3..cad3ec56b671 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -166,7 +166,9 @@
 , withSafeBitstreamReader ? withHeadlessDeps # Buffer boundary checking in bitreaders
 , withMultithread ? true # Multithreading via pthreads/win32 threads
 , withNetwork ? withHeadlessDeps # Network support
-, withPixelutils ? withHeadlessDeps # Pixel utils in libavutil
+  # Currently breaks tests if disabled while libavutil is enabled
+  # https://github.com/NixOS/nixpkgs/issues/355077
+, withPixelutils ? buildAvutil # Pixel utils in libavutil
 , withStatic ? stdenv.hostPlatform.isStatic
 , withShared ? !stdenv.hostPlatform.isStatic
 , withPic ? true
