From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: don't use ffmpeg-full
Date: Sun, 10 Nov 2024 06:59:38 +0000
Message-ID: <354934.patch.6be30af34e46@nixpkgs.nixlore.dev>
In-Reply-To: <354934@nixpkgs.nixlore.dev>
References: <354934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354934/commits/6be30af34e46090d95dd8b81db38c9e18cd8ad89
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular ffmpeg now has SVT-AV1 and AOM support enabled by default.

https://github.com/NixOS/nixpkgs/issues/271863

This effectively reverts 8a3191fa1b0bf9fb9c3d59cfb1184adff4312377
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20e9922915cc..42f957249652 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15421,9 +15421,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
-  obs-studio = qt6Packages.callPackage ../applications/video/obs-studio {
-    ffmpeg = ffmpeg-full;
-  };
+  obs-studio = qt6Packages.callPackage ../applications/video/obs-studio { };
 
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
