From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] losslesscut: cleaup derivation
Date: Sun, 12 Jan 2025 16:07:16 +0000
Message-ID: <373227.patch.ffa605ad6fe2@nixpkgs.nixlore.dev>
In-Reply-To: <373227@nixpkgs.nixlore.dev>
References: <373227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373227/commits/ffa605ad6fe263b5eacd6980f43f230e1e912201
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut-bin/build-from-appimage.nix | 2 --
 pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix      | 8 +++-----
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut-bin/build-from-appimage.nix b/pkgs/by-name/lo/losslesscut-bin/build-from-appimage.nix
index 5aad32368ba7..faf62ceeb2bb 100644
--- a/pkgs/by-name/lo/losslesscut-bin/build-from-appimage.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/build-from-appimage.nix
@@ -9,8 +9,6 @@
 }:
 
 let
-  pname = "losslesscut";
-
   src = fetchurl {
     url = "https://github.com/mifi/lossless-cut/releases/download/v${version}/LosslessCut-linux-x86_64.AppImage";
     inherit hash;
diff --git a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
index 88b27dc5236d..c13fc28be9ac 100644
--- a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
@@ -10,17 +10,15 @@
   metaCommon ? { },
 }:
 
-let
-  pname = "losslesscut";
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
   src = fetchurl {
     url = "https://github.com/mifi/lossless-cut/releases/download/v${version}/LosslessCut-mac-${
       if isAarch64 then "arm64" else "x64"
     }.dmg";
     inherit hash;
   };
-in
-stdenvNoCC.mkDerivation {
-  inherit pname version src;
 
   nativeBuildInputs = [ _7zz ];
 
