From: "Cody McGinnis" <cody@mcginnis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apply nixfmt on changed files
Date: Tue, 17 Sep 2024 22:37:00 +0000
Message-ID: <342670.patch.12aa00e31bae@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670/commits/12aa00e31baeb17900dce9b14dc0743529f78594
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/add-packagelock-deps/default.nix   | 61 +++++++++++--------
 .../dotnet/build-dotnet-module/default.nix    |  7 ++-
 .../dotnet/fetch-nupkg/default.nix            | 45 ++++++++------
 pkgs/development/compilers/dotnet/default.nix | 48 +++++++++------
 4 files changed, 96 insertions(+), 65 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-packagelock-deps/default.nix b/pkgs/build-support/dotnet/add-packagelock-deps/default.nix
index 926606eab680..9c62621cb701 100644
--- a/pkgs/build-support/dotnet/add-packagelock-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-packagelock-deps/default.nix
@@ -12,37 +12,50 @@
 fnOrAttrs: finalAttrs:
 let
   attrs = if builtins.isFunction fnOrAttrs then fnOrAttrs finalAttrs else fnOrAttrs;
-  dependencyTool = callPackage ./tool.nix {};
+  dependencyTool = callPackage ./tool.nix { };
 
   deps =
-    with builtins; let
+    with builtins;
+    let
       projectFiles = attrs.dotnetProjectFiles ++ attrs.dotnetTestProjectFiles;
-      dynamicLockFiles = fromJSON (readFile (runCommand "lockfile-discovery" {
-        inherit projectFiles;
-        sourceDir = "${attrs.src}";
-        buildInputs = [ attrs.dotnet-sdk dependencyTool ];
-      } ''
-        cd "$sourceDir"
-        dependencyTool $projectFiles >$out
-      ''));
-      getDeps = lockFile: let
-        nugetPackageLock = fromJSON (readFile "${attrs.src}/${lockFile}");
-        allDeps' = foldl' (a: b: a // b) { } (attrValues nugetPackageLock.dependencies);
-        allDeps = map (name: { inherit name; } // (getAttr name allDeps')) (attrNames allDeps');
-        filteredDeps = filter (dep: (hasAttr "contentHash" dep) && (hasAttr "resolved" dep)) allDeps;
-      in
-       map (p: {
+      dynamicLockFiles = fromJSON (
+        readFile (
+          runCommand "lockfile-discovery"
+            {
+              inherit projectFiles;
+              sourceDir = "${attrs.src}";
+              buildInputs = [
+                attrs.dotnet-sdk
+                dependencyTool
+              ];
+            }
+            ''
+              cd "$sourceDir"
+              dependencyTool $projectFiles >$out
+            ''
+        )
+      );
+      getDeps =
+        lockFile:
+        let
+          nugetPackageLock = fromJSON (readFile "${attrs.src}/${lockFile}");
+          allDeps' = foldl' (a: b: a // b) { } (attrValues nugetPackageLock.dependencies);
+          allDeps = map (name: { inherit name; } // (getAttr name allDeps')) (attrNames allDeps');
+          filteredDeps = filter (dep: (hasAttr "contentHash" dep) && (hasAttr "resolved" dep)) allDeps;
+        in
+        map (p: {
           pname = p.name;
           version = p.resolved;
           hash = "sha512-${p.contentHash}";
           removeSignature = true;
         }) filteredDeps;
-    in if lib.isList nugetLockFile then
-      lib.unique (map fetchNupkg (foldl' (a: b: a ++ b) [] (map getDeps nugetLockFile)))
+    in
+    if lib.isList nugetLockFile then
+      lib.unique (map fetchNupkg (foldl' (a: b: a ++ b) [ ] (map getDeps nugetLockFile)))
     else if lib.isString nugetLockFile then
       map fetchNupkg (getDeps nugetLockFile)
     else if (lib.isBool nugetLockFile) && nugetLockFile then
-      lib.unique (map fetchNupkg (foldl' (a: b: a ++ b) [] (map getDeps dynamicLockFiles)))
+      lib.unique (map fetchNupkg (foldl' (a: b: a ++ b) [ ] (map getDeps dynamicLockFiles)))
     else
       throw "unhandled nugetLockFile state!";
 
@@ -51,9 +64,7 @@ attrs
 // {
   buildInputs = attrs.buildInputs or [ ] ++ deps;
 
-  passthru =
-    attrs.passthru or { }
-    // {
-      nugetDeps = deps;
-    };
+  passthru = attrs.passthru or { } // {
+    nugetDeps = deps;
+  };
 }
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 1d7919a73c68..ed36c8c60c42 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -214,7 +214,12 @@ stdenvNoCC.mkDerivation (
   let
     args = if lib.isFunction fnOrAttrs then fnOrAttrs (args' // finalAttrs) else fnOrAttrs;
     args' = transformArgs finalAttrs args;
-    inherit (args') nugetDeps nugetLockFile runtimeId meta;
+    inherit (args')
+      nugetDeps
+      nugetLockFile
+      runtimeId
+      meta
+      ;
     args'' = removeAttrs args' [
       "nugetDeps"
       "runtimeId"
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 60555ce554e7..8afbb64b9ebe 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -24,28 +24,33 @@ let
   package = stdenvNoCC.mkDerivation rec {
     inherit pname version;
 
-    src = let
+    src =
+      let
         urls' = if urls != null then urls else [ url ];
-      in fetchurl ({
-      name = "${pname}.${version}.nupkg";
-      # There is no need to verify whether both sha256 and hash are
-      # valid here, because nuget-to-nix does not generate a deps.nix
-      # containing both.
-      inherit
-        sha256
-        hash
-        version
-        ;
-      urls = urls';
+      in
+      fetchurl (
+        {
+          name = "${pname}.${version}.nupkg";
+          # There is no need to verify whether both sha256 and hash are
+          # valid here, because nuget-to-nix does not generate a deps.nix
+          # containing both.
+          inherit
+            sha256
+            hash
+            version
+            ;
+          urls = urls';
 
-    } // (lib.optionalAttrs removeSignature {
-      downloadToTemp = true;
-      postFetch = ''
-        mv $downloadedFile file.zip
-        ${zip}/bin/zip -d file.zip ".signature.p7s"
-        mv file.zip $out
-      '';
-    }));
+        }
+        // (lib.optionalAttrs removeSignature {
+          downloadToTemp = true;
+          postFetch = ''
+            mv $downloadedFile file.zip
+            ${zip}/bin/zip -d file.zip ".signature.p7s"
+            mv file.zip $out
+          '';
+        })
+      );
 
     nativeBuildInputs = [
       unzip
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index c9cceb9a4f9b..502097713015 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -1,24 +1,26 @@
 /*
-How to combine packages for use in development:
-dotnetCombined = with dotnetCorePackages; combinePackages [ sdk_6_0 aspnetcore_7_0 ];
+  How to combine packages for use in development:
+  dotnetCombined = with dotnetCorePackages; combinePackages [ sdk_6_0 aspnetcore_7_0 ];
 
-Hashes and urls are retrieved from:
-https://dotnet.microsoft.com/download/dotnet
+  Hashes and urls are retrieved from:
+  https://dotnet.microsoft.com/download/dotnet
 */
-{ lib
-, config
-, recurseIntoAttrs
-, generateSplicesForMkScope
-, makeScopeWithSplicing'
+{
+  lib,
+  config,
+  recurseIntoAttrs,
+  generateSplicesForMkScope,
+  makeScopeWithSplicing',
 }:
 
 makeScopeWithSplicing' {
   otherSplices = generateSplicesForMkScope "dotnetCorePackages";
-  f = (self:
+  f = (
+    self:
     let
       callPackage = self.callPackage;
 
-      buildDotnet = attrs: callPackage (import ./build-dotnet.nix attrs) {};
+      buildDotnet = attrs: callPackage (import ./build-dotnet.nix attrs) { };
       buildAttrs = {
         buildAspNetCore = attrs: buildDotnet (attrs // { type = "aspnetcore"; });
         buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
@@ -40,16 +42,18 @@ makeScopeWithSplicing' {
         "i686-windows" = "win-x86";
       };
 
-    in {
+    in
+    {
       inherit callPackage;
 
       # Convert a "stdenv.hostPlatform.system" to a dotnet RID
-      systemToDotnetRid = system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
+      systemToDotnetRid =
+        system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
 
-      combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
+      combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) { };
 
-      patchNupkgs = callPackage ./patch-nupkgs.nix {};
-      nugetPackageHook = callPackage ./nuget-package-hook.nix {};
+      patchNupkgs = callPackage ./patch-nupkgs.nix { };
+      nugetPackageHook = callPackage ./nuget-package-hook.nix { };
 
       buildDotnetModule = callPackage ../../../build-support/dotnet/build-dotnet-module { };
       buildDotnetGlobalTool = callPackage ../../../build-support/dotnet/build-dotnet-global-tool { };
@@ -61,13 +65,19 @@ makeScopeWithSplicing' {
       fetchNupkg = callPackage ../../../build-support/dotnet/fetch-nupkg { };
 
       dotnet_8 = recurseIntoAttrs (callPackage ./8 { bootstrapSdk = dotnet_8_0.sdk_8_0_1xx; });
-      dotnet_9 = recurseIntoAttrs (callPackage ./9 {});
-    } // lib.optionalAttrs config.allowAliases {
+      dotnet_9 = recurseIntoAttrs (callPackage ./9 { });
+    }
+    // lib.optionalAttrs config.allowAliases {
       # EOL
       sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
       sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
       sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
       sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
       sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
-    } // dotnet_6_0 // dotnet_7_0 // dotnet_8_0 // dotnet_9_0);
+    }
+    // dotnet_6_0
+    // dotnet_7_0
+    // dotnet_8_0
+    // dotnet_9_0
+  );
 }
