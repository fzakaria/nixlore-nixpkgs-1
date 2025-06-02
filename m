From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annotator: 1.2.1 -> 2.0.0
Date: Mon, 02 Jun 2025 05:10:50 +0000
Message-ID: <413133.patch.f5f8ebf9ee81@nixpkgs.nixlore.dev>
In-Reply-To: <413133@nixpkgs.nixlore.dev>
References: <413133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413133/commits/f5f8ebf9ee81edc12d4288f70867fff667d69f4f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/phase1geo/annotator/compare/1.2.1...2.0.0
---
 pkgs/by-name/an/annotator/package.nix | 33 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
index 2846180b1564..554d2dad4c29 100644
--- a/pkgs/by-name/an/annotator/package.nix
+++ b/pkgs/by-name/an/annotator/package.nix
@@ -6,47 +6,56 @@
   meson,
   ninja,
   vala,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   desktop-file-utils,
+  gtk3,
   libgee,
   pantheon,
   libxml2,
   libhandy,
+  libportal-gtk4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "annotator";
-  version = "1.2.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "phase1geo";
     repo = "annotator";
-    rev = version;
-    hash = "sha256-VHvznkGvrE8o9qq+ijrIStSavq46dS8BqclWEWZ8mG8=";
+    tag = finalAttrs.version;
+    hash = "sha256-mv3fMlYB4XcAWI6O6wN8ujNRDLZlX3ef/gKdOMYEHq0=";
   };
 
+  postPatch = ''
+    substituteInPlace src/Application.vala \
+      --replace-fail 'Environment.set_variable( "GDK_BACKEND", "x11", true );' ""
+  '';
+
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
     desktop-file-utils
   ];
 
   buildInputs = [
     libgee
-    pantheon.granite
+    pantheon.granite7
+    libportal-gtk4
     libxml2
     libhandy
+    gtk3
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Image annotation for Elementary OS";
     homepage = "https://github.com/phase1geo/Annotator";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "com.github.phase1geo.annotator";
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
   };
-}
+})
