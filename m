From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_13/13]_aisleriot:_3.22.34_=E2=86=92_3.22.35?=
Date: Sun, 02 Mar 2025 02:01:58 +0000
Message-ID: <386284.patch.e0bb991e98f3@nixpkgs.nixlore.dev>
In-Reply-To: <386284@nixpkgs.nixlore.dev>
References: <386284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386284/commits/e0bb991e98f3a2f85935f55b9cd22407390aa058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/aisleriot/-/compare/3.22.34...3.22.35
---
 pkgs/by-name/ai/aisleriot/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ai/aisleriot/package.nix b/pkgs/by-name/ai/aisleriot/package.nix
index edc4e0c7d69f..25752df90425 100644
--- a/pkgs/by-name/ai/aisleriot/package.nix
+++ b/pkgs/by-name/ai/aisleriot/package.nix
@@ -1,8 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
-  gitUpdater,
+  fetchurl,
   pkg-config,
   itstool,
   gtk3,
@@ -15,18 +14,16 @@
   libcanberra-gtk3,
   ninja,
   yelp-tools,
+  gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aisleriot";
-  version = "3.22.34";
+  version = "3.22.35";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "aisleriot";
-    rev = finalAttrs.version;
-    hash = "sha256-XaEyh1ZXBvW/4tfuQyEFzvnE2Vv7+4lTUfeXoSCMnHM=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/aisleriot/${lib.versions.majorMinor finalAttrs.version}/aisleriot-${finalAttrs.version}.tar.xz";
+    hash = "sha256-AeYEzXAJo2wMXxVCSpBORvg2LDBrpfa8cfrIpedGO/A=";
   };
 
   nativeBuildInputs = [
@@ -57,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [ "-Dtheme_kde=false" ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = gnome.updateScript {
+      packageName = "aisleriot";
+    };
   };
 
   meta = with lib; {
