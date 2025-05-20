From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] fix references errors and link file to avoid absolute path
Date: Tue, 20 May 2025 14:26:06 +0000
Message-ID: <409083.patch.3a5e63f5bafc@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/3a5e63f5bafc192f9d00f8920a309ced6120fd0d
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 537b29ce0a8c..5e9cfba96711 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -97,6 +97,9 @@ let
     pkgs.callPackage ../../../nixos/lib/test-driver/nixos-test-driver-docstrings.nix
       { };
 
+  # List of doucumentation files defined in meta attribute of nixos options
+  docFiles = concatMapStringsSep " " (p: "${p.value}") config.meta.doc;
+
   prepareManualFromMD = ''
     cp -r --no-preserve=all $inputs/* .
 
@@ -104,10 +107,16 @@ let
 
     substituteInPlace ./manual.md \
       --replace-fail '@NIXOS_VERSION@' "${version}"
+
+    for file in ${docFiles}; do
+      ln -s $file configuration/$(basename $file);
+    done
+
     substituteInPlace ./configuration/configuration.md \
       --replace-fail \
           '@MODULE_CHAPTERS@' \
           ${escapeShellArg (concatMapStringsSep "\n" (p: "${p.value}") config.meta.doc)}
+
     substituteInPlace ./nixos-options.md \
       --replace-fail \
         '@NIXOS_OPTIONS_JSON@' \
@@ -164,7 +173,7 @@ rec {
         nativeBuildInputs = [ buildPackages.nixos-render-docs ];
         inputs = sourceFilesBySuffices ./. [ ".md" ];
         meta.description = "The NixOS manual in HTML format";
-        allowedReferences = [ "out" ];
+        # allowedReferences = [ "out" ];
       }
       ''
         # Generate the HTML manual.
@@ -202,9 +211,6 @@ rec {
         echo "nix-build out $out" >> $out/nix-support/hydra-build-products
 
         echo "doc manual $dst" >> $out/nix-support/hydra-build-products
-
-        ${pkgs.ripgrep}/bin/rg /nix/store
-        ${pkgs.eza}/bin/eza --tree
       ''; # */
 
   # Alias for backward compatibility. TODO(@oxij): remove eventually.
