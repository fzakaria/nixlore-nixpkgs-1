From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: init; replace single package nerdfonts
Date: Wed, 13 Nov 2024 15:00:33 +0000
Message-ID: <355681.patch.8d41364a7e16@nixpkgs.nixlore.dev>
In-Reply-To: <355681@nixpkgs.nixlore.dev>
References: <355681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355681/commits/8d41364a7e1684de9254a0f58ea8579acafa740f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerd-fonts/agave.nix | 16 ++++++
 pkgs/top-level/all-packages.nix      |  4 +-
 pkgs/top-level/nerd-fonts.nix        | 83 ++++++++++++++++++++++++++++
 3 files changed, 102 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/data/fonts/nerd-fonts/agave.nix
 create mode 100644 pkgs/top-level/nerd-fonts.nix

diff --git a/pkgs/data/fonts/nerd-fonts/agave.nix b/pkgs/data/fonts/nerd-fonts/agave.nix
new file mode 100644
index 000000000000..cac75849bc38
--- /dev/null
+++ b/pkgs/data/fonts/nerd-fonts/agave.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  makeNerdFont,
+}:
+
+makeNerdFont {
+  pname = "agave";
+  version = "0.0.1";
+  dirName = "bla";
+
+  unpatchedName = "";
+  meta = {
+    description = "";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d61c44a95e..e8cc6dc3cf18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4599,7 +4599,9 @@ with pkgs;
 
   navilu-font = callPackage ../data/fonts/navilu { stdenv = stdenvNoCC; };
 
-  nerdfonts = callPackage ../data/fonts/nerdfonts { };
+  nerd-fonts = lib.recurseIntoAttrs (import ./nerd-fonts.nix {
+    inherit lib stdenvNoCC newScope;
+  });
 
   netcdf-mpi = netcdf.override {
     hdf5 = hdf5-mpi.override { usev110Api = true; };
diff --git a/pkgs/top-level/nerd-fonts.nix b/pkgs/top-level/nerd-fonts.nix
new file mode 100644
index 000000000000..a02b953fd8e8
--- /dev/null
+++ b/pkgs/top-level/nerd-fonts.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  newScope,
+}:
+
+lib.makeScope newScope (
+  self:
+  let
+    makeNerdFont =
+      args:
+      let
+        passthruAttributes = [
+          "dirName"
+          "originalName"
+          "declaresRFN"
+          "originalDescription"
+          "originalLicense"
+          "releaseVersion"
+        ];
+        args' = builtins.removeAttrs args passthruAttributes;
+      in
+      stdenvNoCC.mkDerivation (
+        lib.recursiveUpdate {
+          dontConfigure = true;
+          dontBuild = true;
+          installPhase = ''
+            runHook preInstall
+
+            dst_opentype=$out/share/fonts/opentype/NerdFonts/${args.dirName}
+            dst_truetype=$out/share/fonts/truetype/NerdFonts/${args.dirName}
+            find -name \*.otf -exec mkdir -p $dst_opentype \; -exec cp -p {} $dst_opentype \;
+            find -name \*.ttf -exec mkdir -p $dst_truetype \; -exec cp -p {} $dst_truetype \;
+
+            runHook postInstall
+          '';
+          dontFixup = true;
+
+          passthru = {
+            updateScript = [
+              ../data/fonts/nerd-fonts/update-specific-font.sh
+              # Helps specifying exactly which font are we updating - based on
+              # upstream's fonts.json file.
+              args.dirName
+            ];
+            # TODO: Inherit passthruAttributes of args here
+          };
+
+          meta = {
+            # description should be specified manually per font, as upstream's
+            # description (available here in args.originalDescription), doesn't
+            # fit our meta.description guidelines.
+            #
+            # License as well should be specified using the licenses in
+            # lib.licenses.
+            homepage = "https://nerdfonts.com/";
+            changelog = "https://github.com/ryanoasis/nerd-fonts/blob/v${args.releaseVersion}/changelog.md";
+            platforms = lib.platforms.all;
+            maintainers = with lib.maintainers; [
+              doronbehar
+              rc-zb
+            ];
+          };
+        } args'
+      );
+    callPackage = self.newScope {
+      inherit makeNerdFont;
+    };
+  in
+  lib.pipe ../data/fonts/nerd-fonts [
+    builtins.readDir
+    # Take only Nix files
+    (lib.filterAttrs (n: v: ((v == "regular") && (lib.hasSuffix ".nix" n))))
+    # Take the file names
+    builtins.attrNames
+    # Remove .nix suffix to get attribute names
+    (map (fName: lib.removeSuffix ".nix" fName))
+    (
+      attributes:
+      lib.genAttrs attributes (a: callPackage (../data/fonts/nerd-fonts + ("/" + a + ".nix")) { })
+    )
+  ]
+)
