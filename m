From: "Jay @ Automated" <jaytpa01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: fix footprints to reference 3D models using the .stpZ extension instead of .step
Date: Wed, 18 Jun 2025 23:58:55 +0000
Message-ID: <417999.patch.8e15fd47c363@nixpkgs.nixlore.dev>
In-Reply-To: <417999@nixpkgs.nixlore.dev>
References: <417999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417999/commits/8e15fd47c3639bc7c5f27e448f8f71fb34ab426e
X-GitHub-Login: berybin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/libraries.nix   | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index 2073b2bd7c16..22a83b74e18e 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -10,7 +10,7 @@
 let
   mkLib =
     name:
-    stdenv.mkDerivation {
+    stdenv.mkDerivation rec {
       pname = "kicad-${name}";
       version = builtins.substring 0 10 (libSrc name).rev;
 
@@ -24,9 +24,20 @@ let
           zip
         ];
 
-      postInstall = lib.optional (name == "packages3d") ''
-        find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
-      '';
+      passthru.postInstallScripts = {
+        footprints = ''
+          FOOTPRINT_DIR=$out/share/kicad/footprints
+          if [ -d $FOOTPRINT_DIR ]; then
+            find $FOOTPRINT_DIR -type f -name '*.kicad_mod' -exec sed -i 's/\.step/\.stpZ/g' {} \;
+          fi
+        '';
+
+        packages3d = ''
+          find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+        '';
+      };
+
+      postInstall = passthru.postInstallScripts.${name} or "";
 
       meta = {
         license = lib.licenses.cc-by-sa-40;
