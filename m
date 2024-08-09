From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webfontkitgenerator: 1.0.3 -> 1.1.1
Date: Fri, 09 Aug 2024 13:28:40 +0000
Message-ID: <333451.patch.abff9b269ab2@nixpkgs.nixlore.dev>
In-Reply-To: <333451@nixpkgs.nixlore.dev>
References: <333451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333451/commits/abff9b269ab2210630ce40cacc3279fefd6a0cc6
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/webfontkitgenerator/default.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/webfontkitgenerator/default.nix b/pkgs/applications/misc/webfontkitgenerator/default.nix
index c4a3a7b86e98..084922718086 100644
--- a/pkgs/applications/misc/webfontkitgenerator/default.nix
+++ b/pkgs/applications/misc/webfontkitgenerator/default.nix
@@ -1,4 +1,5 @@
 { appstream-glib
+, blueprint-compiler
 , desktop-file-utils
 , fetchFromGitHub
 , gettext
@@ -13,22 +14,24 @@
 , ninja
 , pkg-config
 , python3
+, python3Packages
 , stdenv
 , wrapGAppsHook4
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "webfont-kit-generator";
-  version = "1.0.3";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "rafaelmardojai";
     repo = "webfont-kit-generator";
     rev = finalAttrs.version;
-    hash = "sha256-aD/1moWIiU4zpLTW+VHH9n/sj10vCZ8UzB2ey3mR0/k=";
+    hash = "sha256-RrmzHgRnpgQUNECgYA/AJfoxKpX1HQ5I1Pqjb3MK+P4=";
   };
 
   nativeBuildInputs = [
     appstream-glib
+    blueprint-compiler
     desktop-file-utils
     gettext
     gobject-introspection
@@ -46,11 +49,17 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libsoup_3
     (python3.withPackages (ps: with ps; [
+      brotli
       fonttools
       pygobject3
     ]))
   ];
 
+  propagatedBuildInputs = [
+    python3Packages.pygobject3
+    python3Packages.brotli
+  ];
+
   meta = with lib; {
     description = "Webfont Kit Generator is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf & ttf)";
     mainProgram = "webfontkitgenerator";
