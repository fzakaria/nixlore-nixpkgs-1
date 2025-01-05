From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontsdir: fix cross
Date: Sun, 05 Jan 2025 03:32:42 +0000
Message-ID: <371049.patch.dc2bbf1cf1fc@nixpkgs.nixlore.dev>
In-Reply-To: <371049@nixpkgs.nixlore.dev>
References: <371049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371049/commits/dc2bbf1cf1fc968253ff07b25b56eaee1c7a36a3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontdir.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index c0ca9d1b537a..ba4a32fd5919 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -8,7 +8,8 @@ let
 
   cfg = config.fonts.fontDir;
 
-  x11Fonts = pkgs.callPackage (
+  needsNative = pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform;
+  x11Fonts = (if needsNative then pkgs else pkgs.pkgsBuildBuild).callPackage (
     {
       runCommand,
       gzip,
