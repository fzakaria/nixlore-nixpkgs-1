From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] dotnet: install man pages for source-built sdk
Date: Mon, 25 Nov 2024 16:15:03 +0000
Message-ID: <359035.patch.28b89dbc6c65@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/28b89dbc6c6511c60a70f9c86cbb52a7638511fd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2d56972fc89f280233f86184a69bc995866ae6a)
---
 .../compilers/dotnet/combine-packages.nix     | 27 +++++++++-----
 .../development/compilers/dotnet/packages.nix | 20 ++++++++---
 pkgs/development/compilers/dotnet/vmr.nix     |  9 +++++
 pkgs/development/compilers/dotnet/wrapper.nix | 35 +++++++++++--------
 4 files changed, 62 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 90c85d6baa8c..2b5554b2eb94 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -18,7 +18,7 @@ assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
         `with dotnetCorePackages; combinePackages [
             sdk_6_0 aspnetcore_7_0
          ];`'';
-buildEnv {
+(buildEnv {
   name = "dotnet-core-combined";
   paths = map (x: x.unwrapped) dotnetPackages;
   pathsToLink = map (x: "/share/dotnet/${x}") [
@@ -31,13 +31,17 @@ buildEnv {
   ];
   ignoreCollisions = true;
   nativeBuildInputs = [ makeWrapper ];
-  postBuild = ''
-    mkdir -p "$out"/share/dotnet
-    cp "${cli.unwrapped}"/share/dotnet/dotnet $out/share/dotnet
-    cp -R "${cli}"/nix-support "$out"/
-    mkdir "$out"/bin
-    ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
-  '';
+  postBuild =
+    ''
+      mkdir -p "$out"/share/dotnet
+      cp "${cli.unwrapped}"/share/dotnet/dotnet $out/share/dotnet
+      cp -R "${cli}"/nix-support "$out"/
+      mkdir "$out"/bin
+      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+    ''
+    + lib.optionalString (cli ? man) ''
+      ln -s ${cli.man} $man
+    '';
   passthru = {
     inherit (cli) icu;
 
@@ -49,4 +53,9 @@ buildEnv {
   };
 
   inherit (cli) meta;
-}
+}).overrideAttrs
+  ({
+    outputs = [
+      "out"
+    ] ++ lib.optional (cli ? man) "man";
+  })
diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index abc7c0527291..8ab1c3b72637 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -13,7 +13,21 @@
 
 let
   mkWrapper = callPackage ./wrapper.nix { };
-  mkCommon = type: args: mkWrapper type (stdenvNoCC.mkDerivation args);
+  mkCommon =
+    type: args:
+    mkWrapper type (
+      stdenvNoCC.mkDerivation (
+        args
+        // {
+          outputs = args.outputs or [ "out" ] ++ [ "man" ];
+          postFixup =
+            args.postFixup or ""
+            + ''
+              ln -s ${vmr.man} $man
+            '';
+        }
+      )
+    );
   inherit (vmr) targetRid releaseManifest;
 
   # TODO: do this properly
@@ -156,8 +170,6 @@ let
     src = vmr;
     dontUnpack = true;
 
-    outputs = [ "out" ];
-
     installPhase = ''
       runHook preInstall
 
@@ -182,8 +194,6 @@ let
     src = vmr;
     dontUnpack = true;
 
-    outputs = [ "out" ];
-
     installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 94a2eaaea746..4f48584060c9 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -27,6 +27,7 @@
   callPackage,
   unzip,
   yq,
+  installShellFiles,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -90,6 +91,7 @@ stdenv.mkDerivation rec {
       xmlstarlet
       unzip
       yq
+      installShellFiles
     ]
     ++ lib.optionals (lib.versionAtLeast version "9") [
       nodejs
@@ -419,6 +421,11 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   installPhase =
     let
       assets = if (lib.versionAtLeast version "9") then "assets" else targetArch;
@@ -448,6 +455,8 @@ stdenv.mkDerivation rec {
           # TODO: should we fix executable flags here? see dotnetInstallHook
       done
 
+      installManPage src/sdk/documentation/manpages/sdk/*
+
       runHook postInstall
     '';
 
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 43affe153c38..d5d03e184661 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -27,21 +27,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = unwrapped;
   dontUnpack = true;
 
-  doInstallCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out"/bin "$out"/share/dotnet
-    ln -s "$src"/bin/* "$out"/bin
-    runHook postInstall
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/dotnet --info
-    runHook postInstallCheck
-  '';
-
   setupHooks =
     [
       ./dotnet-setup-hook.sh
@@ -57,6 +42,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  outputs = [ "out" ] ++ lib.optional (unwrapped ? man) "man";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"/bin "$out"/share/dotnet
+    ln -s "$src"/bin/* "$out"/bin
+    runHook postInstall
+  '';
+
   postInstall = ''
     # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete
     installShellCompletion --cmd dotnet \
@@ -65,6 +59,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --fish ${./completions/dotnet.fish}
   '';
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/dotnet --info
+    runHook postInstallCheck
+  '';
+
+  postFixup = lib.optionalString (unwrapped ? man) ''
+    ln -s ${unwrapped.man} "$man"
+  '';
   passthru = unwrapped.passthru // {
     inherit unwrapped;
     tests =
