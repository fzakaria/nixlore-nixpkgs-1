From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] update POC
Date: Tue, 07 Jan 2025 00:17:53 +0000
Message-ID: <371613.patch.825814293859@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/8258142938593c0be43392be3a2b42afa7240ba6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 poc/foo-ext/package.nix  | 10 ++++--
 poc/foo/package.nix      | 15 ++++++---
 poc/keypunch/package.nix | 66 +++++++++++++++-------------------------
 poc/mk-derivation-2.nix  | 12 +++++---
 4 files changed, 50 insertions(+), 53 deletions(-)

diff --git a/poc/foo-ext/package.nix b/poc/foo-ext/package.nix
index d4e471a45141..7098f9fd9d51 100644
--- a/poc/foo-ext/package.nix
+++ b/poc/foo-ext/package.nix
@@ -1,7 +1,11 @@
 { poc-foo, ... }:
 
 poc-foo.overrideAttrs (
-  finalAttrs: prevAttrs: {
+  finalAttrs:
+  let
+    inherit (finalAttrs.__pkgs) pkgsBuildHost pkgsHostTarget;
+  in
+  prevAttrs: {
     installPhase = ''
       ${prevAttrs.installPhase or ""}
       echo hello world $someVal
@@ -9,10 +13,10 @@ poc-foo.overrideAttrs (
 
     someVal = "123";
 
-    sayer = finalAttrs.__pkgs.buildPackages.kittysay;
+    sayer = pkgsBuildHost.kittysay;
 
     depsInPath = prevAttrs.depsInPath // {
-      jdk = finalAttrs.__pkgs.jdk17;
+      jdk = pkgsHostTarget.jdk17;
     };
 
     shellVars = prevAttrs.shellVars or { } // {
diff --git a/poc/foo/package.nix b/poc/foo/package.nix
index c8f3b63063d7..5bee226ab07d 100644
--- a/poc/foo/package.nix
+++ b/poc/foo/package.nix
@@ -1,20 +1,25 @@
-{ lib, mkDerivation2, ... }:
+{
+  lib,
+  mkDerivation2,
+  pkgsHostTarget, # we could also do finalAttrs.__pkgs.pkgsHostTarget, or use packages straight from the { ... }:
+  pkgsBuildHost,
+  ...
+}:
 
 (mkDerivation2 (finalAttrs: {
   name = "foooooo";
 
-  src = finalAttrs.__pkgs.balls.src;
+  src = pkgsHostTarget.balls.src;
 
-  sayer = finalAttrs.__pkgs.buildPackages.cowsay;
+  sayer = pkgsBuildHost.cowsay;
 
   installPhase = ''
     ${lib.getExe finalAttrs.sayer} "My javac version is: $(javac -version 2>&1)"
-
     touch $out
   '';
 
   depsInPath = {
-    jdk = finalAttrs.__pkgs.pkgsBuildHost.jdk8;
+    jdk = pkgsBuildHost.jdk8;
   };
 
   ## this should probably go in mkDerivation2's definition
diff --git a/poc/keypunch/package.nix b/poc/keypunch/package.nix
index 73e2d3fa937b..b8c9614c28a6 100644
--- a/poc/keypunch/package.nix
+++ b/poc/keypunch/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   mkDerivation2,
-  fetchFromGitHub,
-  nix-update-script,
   ...
 }:
 
@@ -11,56 +9,42 @@ mkDerivation2 (finalAttrs: {
   pname = "keypunch";
   version = "5.1";
 
-  src = fetchFromGitHub {
+  src = finalAttrs.__pkgs.fetchFromGitHub {
     owner = "bragefuglseth";
     repo = "keypunch";
     tag = "v${finalAttrs.version}";
     hash = "sha256-C0WD8vBPlKvCJHVJHSfEbMIxNARoRrCn7PNebJ0rkoI=";
   };
 
-  inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) fetchCargoTarball cargoSetupHook; # do we care that it's pkgsBuildHost?
-  inherit (finalAttrs.__pkgs.pkgsBuildHost)
-    cargo
-    rustc
-    meson
-    ninja
-    pkg-config
-    appstream
-    blueprint-compiler
-    desktop-file-utils
-    gettext
-    wrapGAppsHook4
-    ;
-  inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
+  depsInPath = {
+    inherit (finalAttrs.__pkgs.pkgsBuildHost.rustPlatform) cargoSetupHook; # do we care that it's pkgsBuildHost?
+    inherit (finalAttrs.__pkgs.pkgsBuildHost)
+      cargo
+      rustc
+      meson
+      ninja
+      pkg-config
+      appstream
+      blueprint-compiler
+      desktop-file-utils
+      gettext
+      wrapGAppsHook4
+      ;
+  };
+
+  deps = {
+    inherit (finalAttrs.__pkgs.pkgsHostTarget) libadwaita;
+  };
 
-  cargoDeps = finalAttrs.fetchCargoTarball {
+  # we use the value directly, so it's not overridable
+  cargoDeps = finalAttrs.__pkgs.rustPlatform.fetchCargoTarball {
     inherit (finalAttrs) pname version src;
     hash = "sha256-RufJy5mHuirAO056p5/w63jw5h00E41t+H4VQP3kPks=";
   };
 
-  # new syntax for this would be useful
-  nativeBuildInputs = with finalAttrs; [
-    # getDev should be used
-
-    cargoSetupHook
-    cargo
-    rustc
-
-    meson
-    ninja
-
-    pkg-config
-    appstream
-    blueprint-compiler
-    desktop-file-utils
-    gettext
-
-    wrapGAppsHook4
-  ];
+  nativeBuildInputs = lib.attrValues finalAttrs.depsInPath;
 
-  buildInputs = [
-    (lib.getDev finalAttrs.libadwaita)
-  ];
+  buildInputs = map lib.getDev (lib.attrValues finalAttrs.deps);
 
   shellVars = {
     inherit (finalAttrs)
@@ -72,7 +56,7 @@ mkDerivation2 (finalAttrs: {
   };
 
   # TODO: check if this works or not
-  updateScript = nix-update-script { };
+  updateScript = finalAttrs.__pkgs.nix-update-script { };
 
   meta = {
     description = "Practice your typing skills";
diff --git a/poc/mk-derivation-2.nix b/poc/mk-derivation-2.nix
index 0ec952ead1b6..79050f6649c2 100644
--- a/poc/mk-derivation-2.nix
+++ b/poc/mk-derivation-2.nix
@@ -22,12 +22,17 @@ let
     let
       overrideAttrs = f0: mkBaseDerivationExtensible (lib.extends (lib.toExtension f0) rattrs);
 
+      helperAttrs = {
+        inherit finalPackage;
+        __pkgs = defaultPkgs;
+      };
+
       # NOTE: The following is a hint that will be printed by the Nix cli when
       # encountering an infinite recursion. It must not be formatted into
       # separate lines, because Nix would only show the last line of the comment.
 
       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-      args = rattrs (args // { inherit finalPackage; });
+      args = rattrs (args // helperAttrs);
       #              ^^^^
       # TODO: should overrideAttrs come before or after args?
       finalPackage = mkBaseDerivationSimple ({ inherit overrideAttrs; } // args);
@@ -42,8 +47,8 @@ let
         inherit (drv)
           name
           outputs
-          builder
-          args
+          builder # maybe don't keep (part of drvAttrs)
+          args # maybe don't keep (part of drvAttrs)
           system
           drvPath
           outPath
@@ -129,7 +134,6 @@ let
       outputs = [ "out" ];
       doCheck = finalAttrs.stdenv.buildPlatform.canExecute finalAttrs.stdenv.hostPlatform;
       envVars = { };
-      __pkgs = defaultPkgs;
     }
     // prevAttrs
     // {
