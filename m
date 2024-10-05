From: "Timo Verbrugghe" <timo@hotmail.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Runtimedep update for Ryujinx
Date: Sat, 05 Oct 2024 21:20:34 +0000
Message-ID: <346738.patch.23f8b5b81505@nixpkgs.nixlore.dev>
In-Reply-To: <346738@nixpkgs.nixlore.dev>
References: <346738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346738/commits/23f8b5b81505f576a69796ca11c64b40f43f4401
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added fontconfig as runtime dependency for Ryujinx, since otherwise ryujinx won't launch stating that libSkiaSharp shared library or one of its dependencies is not able to load (libfontconfig.so.1 is missing).

Tested locally by adding this runtime dependency and running on my nixos install.
---
 pkgs/by-name/ry/ryujinx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index 6e698c3314f0..3990936149cf 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -21,6 +21,7 @@
 , udev
 , SDL2
 , SDL2_mixer
+, fontconfig
 }:
 
 buildDotnetModule rec {
@@ -50,6 +51,7 @@ buildDotnetModule rec {
     vulkan-loader
     ffmpeg
     udev
+    fontconfig
 
     # Avalonia UI
     glew
