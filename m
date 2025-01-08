From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phosh-mobile-settings: cleanup
Date: Wed, 08 Jan 2025 02:31:34 +0000
Message-ID: <372008.patch.5b2f865c67bf@nixpkgs.nixlore.dev>
In-Reply-To: <372008@nixpkgs.nixlore.dev>
References: <372008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372008/commits/5b2f865c67bfcf019ba647c4462034a20b9aae1c
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index d7acf3e46a3d..7a037e6fc056 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -22,7 +22,7 @@
 , gmobile
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "phosh-mobile-settings";
   version = "0.44.0";
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     group = "World";
     owner = "Phosh";
     repo = "phosh-mobile-settings";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-ysQ0lwCS1bQLRQg2aoauyAYnhAqM5B7c3neKJvqcsjw=";
   };
 
@@ -58,12 +58,6 @@ stdenv.mkDerivation rec {
     gmobile
   ];
 
-  postPatch = ''
-    # There are no schemas to compile.
-    substituteInPlace meson.build \
-      --replace 'glib_compile_schemas: true' 'glib_compile_schemas: false'
-  '';
-
   postInstall = ''
     # this is optional, but without it phosh-mobile-settings won't know about lock screen plugins
     ln -s '${phosh}/lib/phosh' "$out/lib/phosh"
@@ -74,13 +68,13 @@ stdenv.mkDerivation rec {
     updateScript = directoryListingUpdater { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Settings app for mobile specific things";
     mainProgram = "phosh-mobile-settings";
     homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
-    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${version}/debian/changelog";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ rvl ];
-    platforms = platforms.linux;
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${finalAttrs.version}/debian/changelog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rvl ];
+    platforms = lib.platforms.linux;
   };
-}
+})
