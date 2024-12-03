From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] dotnet: enable strictDeps
Date: Tue, 03 Dec 2024 21:27:48 +0000
Message-ID: <361563.patch.70bf01ca94c2@nixpkgs.nixlore.dev>
In-Reply-To: <361563@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563/commits/70bf01ca94c238dae5a7e2908a66994464546fc0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/dotnet/fetch-nupkg/default.nix |  2 ++
 .../dotnet/make-nuget-source/default.nix         |  2 ++
 .../compilers/dotnet/build-dotnet.nix            |  5 +++--
 pkgs/development/compilers/dotnet/dotnet.nix     |  2 ++
 pkgs/development/compilers/dotnet/packages.nix   |  3 +++
 pkgs/development/compilers/dotnet/update.nix     |  2 ++
 pkgs/development/compilers/dotnet/vmr.nix        | 16 +++++++++-------
 pkgs/development/compilers/dotnet/wrapper.nix    | 10 ++++++++--
 8 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index e653bbb0376c..dc80fac2f860 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -35,6 +35,8 @@ lib.makeOverridable (
           ;
       };
 
+      strictDeps = true;
+
       nativeBuildInputs = [
         unzip
         patchNupkgs
diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
index 4cf9c1a7412a..a4a837941760 100644
--- a/pkgs/build-support/dotnet/make-nuget-source/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-source/default.nix
@@ -9,6 +9,8 @@
 stdenvNoCC.mkDerivation (lib.recursiveUpdate {
   inherit name;
 
+  strictDeps = true;
+
   nativeBuildInputs = [ python3 ];
 
   buildCommand = ''
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index ede86ad04eb4..5b24e2d58cb0 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -101,14 +101,16 @@ mkWrapper type (
   stdenv.mkDerivation rec {
     inherit pname version;
 
+    strictDeps = true;
+
     # Some of these dependencies are `dlopen()`ed.
     nativeBuildInputs =
       [
         makeWrapper
       ]
+      ++ lib.optional (type == "sdk") xmlstarlet
       ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
       ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
-        xmlstarlet
         sigtool
       ];
 
@@ -118,7 +120,6 @@ mkWrapper type (
       icu
       libkrb5
       curl
-      xmlstarlet
     ] ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
 
     src = fetchurl (
diff --git a/pkgs/development/compilers/dotnet/dotnet.nix b/pkgs/development/compilers/dotnet/dotnet.nix
index 2a61a5cb01ed..3c748ee0eee5 100644
--- a/pkgs/development/compilers/dotnet/dotnet.nix
+++ b/pkgs/development/compilers/dotnet/dotnet.nix
@@ -36,6 +36,8 @@ let
             hash = artifactsHash;
           };
 
+          strictDeps = true;
+
           sourceRoot = ".";
 
           installPhase = ''
diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index e8819a14611c..25129a9fb3ba 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -19,6 +19,7 @@ let
       stdenvNoCC.mkDerivation (
         args
         // {
+          strictDeps = true;
           outputs = args.outputs or [ "out" ] ++ [ "man" ];
           postFixup =
             args.postFixup or ""
@@ -41,6 +42,8 @@ let
       src = vmr;
       dontUnpack = true;
 
+      strictDeps = true;
+
       nativeBuildInputs = [
         xmlstarlet
         nugetPackageHook
diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 4fa837a4a274..a5b19b48c2e1 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -23,6 +23,8 @@ let
   pkg = stdenvNoCC.mkDerivation {
     name = "update-dotnet-vmr-env";
 
+    strictDeps = true;
+
     nativeBuildInputs = [
       nix
       curl
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 45c10ebd3b39..6a3d5ee6c4d2 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -73,8 +73,14 @@ stdenv.mkDerivation rec {
     hash = tarballHash;
   };
 
+  strictDeps = true;
+
   nativeBuildInputs =
     [
+      # this gets copied into the tree, but we still need the sandbox profile
+      bootstrapSdk
+      # the propagated build inputs in llvm.dev break swift compilation
+      llvm.out
       ensureNewerSourcesForZipFilesHook
       jq
       curl.bin
@@ -91,15 +97,14 @@ stdenv.mkDerivation rec {
       nodejs
     ]
     ++ lib.optionals isDarwin [
+      xcbuild
+      swift
       getconf
+      sigtool
     ];
 
   buildInputs =
     [
-      # this gets copied into the tree, but we still need the sandbox profile
-      bootstrapSdk
-      # the propagated build inputs in llvm.dev break swift compilation
-      llvm.out
       zlib
       _icu
       openssl
@@ -111,14 +116,11 @@ stdenv.mkDerivation rec {
     ++ lib.optionals isDarwin (
       with apple_sdk.frameworks;
       [
-        xcbuild
-        swift
         (krb5.overrideAttrs (old: {
           # the propagated build inputs break swift compilation
           buildInputs = old.buildInputs ++ old.propagatedBuildInputs;
           propagatedBuildInputs = [ ];
         }))
-        sigtool
         Foundation
         CoreFoundation
         CryptoKit
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 3e492491afd7..49f165be117b 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -38,6 +38,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   propagatedSandboxProfile = toString unwrapped.__propagatedSandboxProfile;
 
+  strictDeps = true;
+
   propagatedBuildInputs = lib.optional (type == "sdk") nugetPackageHook;
 
   nativeBuildInputs = [ installShellFiles ];
@@ -81,6 +83,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             template,
             usePackageSource ? false,
             build,
+            nativeBuildInputs ? [ ],
             buildInputs ? [ ],
             runtime ? finalAttrs.finalPackage.runtime,
             runInputs ? [ ],
@@ -91,7 +94,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             sdk = finalAttrs.finalPackage;
             built = stdenv.mkDerivation {
               name = "dotnet-test-${name}";
-              buildInputs = [ sdk ] ++ buildInputs ++ lib.optional (usePackageSource) sdk.packages;
+              strictDeps = true;
+              nativeBuildInputs = [ sdk ] ++ nativeBuildInputs;
+              buildInputs = buildInputs ++ lib.optional (usePackageSource) sdk.packages;
               # make sure ICU works in a sandbox
               propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
               unpackPhase = ''
@@ -224,11 +229,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
             template = "console";
             usePackageSource = true;
+            nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin swiftPackages.swift;
             buildInputs =
               [
                 zlib
               ]
-              ++ lib.optional stdenv.hostPlatform.isDarwin (
+              ++ lib.optionals stdenv.hostPlatform.isDarwin (
                 with darwin;
                 with apple_sdk.frameworks;
                 [
