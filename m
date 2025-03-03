From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adwaita-fonts: Add update script
Date: Mon, 03 Mar 2025 14:17:39 +0000
Message-ID: <386737.patch.4b1a4f861bc5@nixpkgs.nixlore.dev>
In-Reply-To: <386737@nixpkgs.nixlore.dev>
References: <386737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386737/commits/4b1a4f861bc5cf3969b2a8536eb859432ed85f2f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is handled in GNOME bulk updates.
---
 pkgs/by-name/ad/adwaita-fonts/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
index 52f79327a0ab..d1b044794793 100644
--- a/pkgs/by-name/ad/adwaita-fonts/package.nix
+++ b/pkgs/by-name/ad/adwaita-fonts/package.nix
@@ -1,21 +1,19 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   ninja,
+  gnome,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adwaita-fonts";
   version = "48.2";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "adwaita-fonts";
-    tag = "${finalAttrs.version}";
-    hash = "sha256-rXr4U5k0MUz766F5kVssZfM6Ra/hQOe/HLpGss2aZuo=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/adwaita-fonts/${lib.versions.major finalAttrs.version}/adwaita-fonts-${finalAttrs.version}.tar.xz";
+    hash = "sha256-FW9+kvL4LlJ/xzwwnbsjfApKXDqVvF7pSl77aUfFU+A=";
   };
 
   nativeBuildInputs = [
@@ -23,6 +21,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "adwaita-fonts";
+    };
+  };
+
   meta = {
     description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
