From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_066/100]_gnome-console:_46.0_=E2=86=92_47.beta?=
Date: Sun, 11 Aug 2024 13:55:48 +0000
Message-ID: <333911.patch.d01d4732e467@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/d01d4732e46760fbd239c307ac5773433c711fb8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/console/-/compare/46.0...47.beta

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 .../terminal-emulators/gnome-console/default.nix     | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
index 5884f65c61ed..74d280199aff 100644
--- a/pkgs/applications/terminal-emulators/gnome-console/default.nix
+++ b/pkgs/applications/terminal-emulators/gnome-console/default.nix
@@ -6,6 +6,7 @@
 , libgtop
 , gtk4
 , libadwaita
+, pango
 , pcre2
 , vte-gtk4
 , desktop-file-utils
@@ -18,11 +19,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-console";
-  version = "46.0";
+  version = "47.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-console/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-FhnOcBdzssDJA3GPVHaMGS6lB0UU1VoXdKkslyMdbD4=";
+    hash = "sha256-4BEW9fRrHBjku++V5l2295culA9T1AmibBxhTW36zrE=";
   };
 
   nativeBuildInputs = [
@@ -38,10 +39,17 @@ stdenv.mkDerivation rec {
     libgtop
     gtk4
     libadwaita
+    pango
     pcre2
     vte-gtk4
   ];
 
+  preFixup = ''
+    # FIXME: properly address https://github.com/NixOS/nixpkgs/pull/333911#issuecomment-2362710334
+    # and https://gitlab.gnome.org/GNOME/console/-/commit/c81801c82f186f20
+    gappsWrapperArgs+=(--set "TERM" "xterm-256color")
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnome-console";
