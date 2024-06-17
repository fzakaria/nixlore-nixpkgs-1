From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keymapp: 1.1.1 -> 1.2.1
Date: Mon, 17 Jun 2024 20:12:51 +0000
Message-ID: <320606.patch.3f82beef06fb@nixpkgs.nixlore.dev>
In-Reply-To: <320606@nixpkgs.nixlore.dev>
References: <320606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320606/commits/3f82beef06fb1e8e990bdcfac1d6b1dbe3639e2e
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index ca24bcc94a4f..c2777ce5c8e5 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -3,10 +3,10 @@
   lib,
   fetchurl,
   autoPatchelfHook,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   libusb1,
-  webkitgtk,
-  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
   writeShellScript,
   makeDesktopItem,
   copyDesktopItems,
@@ -26,23 +26,23 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "keymapp";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchurl {
     url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
-    hash = "sha256-tbRlJ65hHPBDwoXAXf++OdcW67RcqR1x1vfhbPCo1Ls=";
+    hash = "sha256-WiazQD40dG72B9tl4DwcMJgoVEl/Dgq55AHgeqK+sq8=";
   };
 
   nativeBuildInputs = [
     copyDesktopItems
     autoPatchelfHook
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     libusb1
-    webkitgtk
-    gtk3
+    webkitgtk_4_1
+    libsoup_3
   ];
 
   sourceRoot = ".";
