From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.prl-tools: 19.4.1-54985 -> 20.0.0-55653
Date: Thu, 12 Sep 2024 02:26:24 +0000
Message-ID: <341283.patch.0f319902bb71@nixpkgs.nixlore.dev>
In-Reply-To: <341283@nixpkgs.nixlore.dev>
References: <341283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341283/commits/0f319902bb7130d7fbac9ec391cf3f20d788ea90
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/prl-tools/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 9b2d6778f925..bb8a81d46056 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -8,6 +8,7 @@
 , perl
 , undmg
 , dbus-glib
+, fuse
 , glib
 , xorg
 , zlib
@@ -36,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prl-tools";
-  version = "19.4.1-54985";
+  version = "20.0.0-55653";
 
   # We download the full distribution to extract prl-tools-lin.iso from
   # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
   src = fetchurl {
     url = "https://download.parallels.com/desktop/v${lib.versions.major finalAttrs.version}/${finalAttrs.version}/ParallelsDesktop-${finalAttrs.version}.dmg";
-    hash = "sha256-VBHCsxaMI6mfmc/iQ4hJW/592rKck9HilTX2Hq7Hb5s=";
+    hash = "sha256-ohGhaLVzXuR/mQ6ToeGbTixKy01F14JSgTs128vGZXM=";
   };
 
   hardeningDisable = [ "pic" "format" ];
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus-glib
+    fuse
     glib
     xorg.libX11
     xorg.libXcomposite
