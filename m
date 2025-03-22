From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mediainfo-gui: 24.06 -> 25.03
Date: Sat, 22 Mar 2025 13:07:10 +0000
Message-ID: <392088.patch.2eb555747e11@nixpkgs.nixlore.dev>
In-Reply-To: <392088@nixpkgs.nixlore.dev>
References: <392088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392088/commits/2eb555747e1163ed063b7c73638c7bdf61310a89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediainfo-gui/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mediainfo-gui/package.nix b/pkgs/by-name/me/mediainfo-gui/package.nix
index cb4f5a8b0100..4564d933b5c3 100644
--- a/pkgs/by-name/me/mediainfo-gui/package.nix
+++ b/pkgs/by-name/me/mediainfo-gui/package.nix
@@ -9,20 +9,16 @@
   desktop-file-utils,
   libSM,
   imagemagick,
-  darwin,
   wrapGAppsHook3,
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks) Cocoa;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mediainfo-gui";
-  version = "24.06";
+  version = "25.03";
 
   src = fetchurl {
     url = "https://mediaarea.net/download/source/mediainfo/${finalAttrs.version}/mediainfo_${finalAttrs.version}.tar.xz";
-    hash = "sha256-MvSoKjHjhuF3/fbkwjcFPkdbUBCJJpqyxylFKgkxNSA=";
+    hash = "sha256-wpO7MPIx3FMQuYDv2E/n0za4MQto6DJlzxZtf3/Dhsk=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     libSM
     imagemagick
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
+  ];
 
   sourceRoot = "MediaInfo/Project/GNU/GUI";
 
