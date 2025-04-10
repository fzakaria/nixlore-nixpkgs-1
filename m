From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boatswain: modernize and clean up deps
Date: Thu, 10 Apr 2025 17:29:33 +0000
Message-ID: <397752.patch.672d6e664d40@nixpkgs.nixlore.dev>
In-Reply-To: <397752@nixpkgs.nixlore.dev>
References: <397752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397752/commits/672d6e664d404e9a4b7e200a07d33f6f5c6003fc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 249670c2251e6525d27bbb93f4802988130ba9dd)
---
 pkgs/by-name/bo/boatswain/package.nix | 57 +++++++++++++++------------
 1 file changed, 31 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/bo/boatswain/package.nix b/pkgs/by-name/bo/boatswain/package.nix
index cb49a6e3c42e..0337b0fe65b3 100644
--- a/pkgs/by-name/bo/boatswain/package.nix
+++ b/pkgs/by-name/bo/boatswain/package.nix
@@ -1,27 +1,27 @@
 {
   lib,
   stdenv,
+  appstream,
+  desktop-file-utils,
   fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
+  glib,
+  graphene,
   gtk4,
-  libgee,
-  libadwaita,
-  wrapGAppsHook4,
-  appstream-glib,
-  desktop-file-utils,
-  libpeas,
-  libportal-gtk4,
   gusb,
   hidapi,
   json-glib,
+  libadwaita,
+  libpeas2,
+  libportal-gtk4,
   libsecret,
   libsoup_3,
-  libpeas2,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "boatswain";
   version = "5.0";
 
@@ -29,40 +29,45 @@ stdenv.mkDerivation rec {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "boatswain";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-XE4MxaV9BXl5EQjumO/6HhRHfAyjjc5BeYFPAa+mdWY=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    glib
+    gtk4
+    json-glib
+    libpeas2
     meson
     ninja
     pkg-config
     wrapGAppsHook4
-    appstream-glib
-    desktop-file-utils
   ];
 
   buildInputs = [
+    graphene
     gtk4
-    libadwaita
-    libgee
-    libpeas
-    libportal-gtk4
     gusb
     hidapi
-    json-glib
+    libadwaita
+    libpeas2
+    libportal-gtk4
     libsecret
     libsoup_3
-    libpeas2
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Control Elgato Stream Deck devices";
     homepage = "https://gitlab.gnome.org/World/boatswain";
+    changelog = "https://gitlab.gnome.org/World/boatswain/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ _0xMRTT ];
     mainProgram = "boatswain";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ _0xMRTT ];
+    platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
