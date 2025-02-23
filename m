From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] turnon: fixed crashing due to missing settings gschema
Date: Sun, 23 Feb 2025 16:22:16 +0000
Message-ID: <384547.patch.a197baaa112b@nixpkgs.nixlore.dev>
In-Reply-To: <384547@nixpkgs.nixlore.dev>
References: <384547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384547/commits/a197baaa112b50b2809b784b5453260539a8164a
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnon/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index 37c4a04ed449..f297baccc013 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -8,6 +8,7 @@
   libadwaita,
   blueprint-compiler,
   wrapGAppsHook4,
+  gsettings-desktop-schemas,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,13 +35,18 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libadwaita
+    gsettings-desktop-schemas
   ];
 
   strictDeps = true;
 
-  preBuild = ''
-    blueprint-compiler format resources/**/*.blp
-  '';
+  postInstall =
+    # The build.rs compiles the settings schema and writes the compiled file next to the .xml file.
+    # This copies the compiled file to a path that can be detected by gsettings-desktop-schemas
+    ''
+      mkdir -p "$out/share/glib-2.0/schemas"
+      cp "schemas/gschemas.compiled" "$out/share/glib-2.0/schemas"
+    '';
 
   meta = {
     description = "Turn on devices in your local network";
