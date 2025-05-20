From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] nixos/manual: two build for single and multipage
Date: Tue, 20 May 2025 14:26:27 +0000
Message-ID: <409083.patch.d0f83436a47b@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/d0f83436a47bb57e035cc61bbd845795537cba5e
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't update the CI on purpose since PR #412102 refactored it
---
 doc/doc-support/package.nix  |  3 ++-
 nixos/doc/manual/default.nix | 15 +++++++++++++--
 nixos/release.nix            |  1 +
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index fd2f835b6322..ea7bf7e2f37f 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -16,6 +16,7 @@
   roboto,
   treefmt,
   nixosOptionsDoc,
+  singlePageManual ? true,
 }:
 stdenvNoCC.mkDerivation (
   finalAttrs:
@@ -117,7 +118,7 @@ stdenvNoCC.mkDerivation (
         --script ./anchor-use.js \
         --toc-depth 1 \
         --section-toc-depth 1 \
-        --into-pages \
+        ${if !singlePageManual then "--into-pages" else ""} \
         manual.md \
         out/index.html
 
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 7a2128918d81..c83151a7164b 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -139,6 +139,7 @@ let
         ${systemdServiceOptions.optionsJSON}/${common.outputPath}/options.json
   '';
 
+<<<<<<< HEAD
   portableServiceOptions = buildPackages.nixosOptionsDoc {
     inherit (evalModules { modules = [ ../../modules/system/service/portable/service.nix ]; }) options;
     inherit revision warningsAreErrors;
@@ -164,12 +165,16 @@ let
       };
   };
 
+in
+rec {
+  inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
+
 in
 rec {
   inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
 
   # Generate the NixOS manual.
-  manualHTML =
+  generateManualHTML = singlePageManual:
     runCommand "nixos-manual-html"
       {
         nativeBuildInputs = [ buildPackages.nixos-render-docs ];
@@ -202,7 +207,7 @@ rec {
           --script ./anchor.min.js \
           --script ./anchor-use.js \
           --toc-depth 1 \
-          --into-pages \
+          ${if !singlePageManual then "--into-pages" else ""} \
           --chunk-toc-depth 1 \
           ./manual.md \
           $dst/${common.indexPath}
@@ -214,6 +219,12 @@ rec {
 
         echo "doc manual $dst" >> $out/nix-support/hydra-build-products
       ''; # */
+in
+rec {
+  inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
+
+  manualHTML = generateManualHTML true;
+  multiPagesManualHTML = generateManualHTML false;
 
   # Alias for backward compatibility. TODO(@oxij): remove eventually.
   manual = manualHTML;
diff --git a/nixos/release.nix b/nixos/release.nix
index 207d76704b5e..6bf5394930a2 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -186,6 +186,7 @@ rec {
   };
 
   manualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML);
+  multiPagesManualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.multiPagesManualHTML);
   manual = manualHTML; # TODO(@oxij): remove eventually
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
   nixos-configuration-reference-manpage = buildFromConfig ({ ... }: { }) (
