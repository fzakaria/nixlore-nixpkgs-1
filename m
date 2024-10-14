From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dotnet: add support for cross compiling to windows
Date: Mon, 14 Oct 2024 00:56:58 +0000
Message-ID: <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
In-Reply-To: <348390@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390/commits/19f8d48cad9cf2d693a742a47d55d8a3c8f25ea8
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/add-nuget-deps/default.nix         | 12 +++++------
 .../dotnet/build-dotnet-module/default.nix    |  4 ++--
 .../build-dotnet-module/hooks/default.nix     | 15 +++++++------
 .../compilers/dotnet/build-dotnet.nix         | 21 ++++++++++---------
 .../compilers/dotnet/combine-packages.nix     |  2 --
 .../compilers/dotnet/nuget-package-hook.nix   |  9 +++-----
 pkgs/development/compilers/dotnet/sigtool.nix |  4 ++--
 pkgs/development/compilers/dotnet/wrapper.nix |  5 +++--
 8 files changed, 33 insertions(+), 39 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 7ddd7a556d40..d825beea4ca3 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -4,12 +4,10 @@
   nix,
   lib,
   replaceVarsWith,
-  nuget-to-nix,
-  nixfmt-rfc-style,
-  nuget-to-json,
   cacert,
   fetchNupkg,
   callPackage,
+  buildPackages,
 }:
 
 {
@@ -88,11 +86,11 @@ attrs
             src = ./fetch-deps.sh;
             isExecutable = true;
             replacements = {
-              binPath = lib.makeBinPath [
+              binPath = lib.makeBinPath (with buildPackages; [
                 nuget-to-nix
                 nixfmt-rfc-style
                 nuget-to-json
-              ];
+              ]);
             };
           };
 
@@ -108,7 +106,7 @@ attrs
               ''$(mktemp -t "${finalAttrs.pname or finalPackage.name}-deps-XXXXXX.nix")'';
 
         in
-        writeShellScript "${finalPackage.name}-fetch-deps" ''
+        buildPackages.writeShellScript "${finalPackage.name}-fetch-deps" ''
           set -euo pipefail
 
           echo 'fetching dependencies for' ${lib.escapeShellArg finalPackage.name} >&2
@@ -129,7 +127,7 @@ attrs
 
           cd "$TMPDIR"
 
-          NIX_BUILD_SHELL=${lib.escapeShellArg runtimeShell} ${nix}/bin/nix-shell \
+          NIX_BUILD_SHELL=${lib.escapeShellArg buildPackages.runtimeShell} ${buildPackages.nix}/bin/nix-shell \
             --pure --keep NUGET_HTTP_CACHE_PATH --run 'source '${lib.escapeShellArg innerScript}' '"''${depsFile@Q}" "${drv}"
         '';
     };
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 418e21b36c70..b4628f11b223 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -94,7 +94,7 @@ let
 
       platforms =
         if args ? meta.platforms then
-          lib.intersectLists args.meta.platforms dotnet-sdk.meta.platforms
+          args.meta.platforms
         else
           dotnet-sdk.meta.platforms;
 
@@ -174,7 +174,7 @@ let
               ++ (if (lib.length components) < 4 then lib.replicate (4 - (lib.length components)) "0" else [ ])
             );
 
-      makeWrapperArgs = args.makeWrapperArgs or [ ] ++ [
+      makeWrapperArgs = args.makeWrapperArgs or [ ] ++ lib.optionals (!stdenvNoCC.hostPlatform.isWindows) [
         "--prefix"
         "LD_LIBRARY_PATH"
         ":"
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index 2399efb43989..f3f2f57fbf8c 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -1,9 +1,9 @@
 {
+  stdenv,
   lib,
   which,
   coreutils,
   makeSetupHook,
-  zip,
   # Passed from ../default.nix
   dotnet-sdk,
   dotnet-runtime,
@@ -23,19 +23,18 @@
 
   dotnetInstallHook = makeSetupHook {
     name = "dotnet-install-hook";
-    substitutions = {
-      inherit zip;
-    };
   } ./dotnet-install-hook.sh;
 
   dotnetFixupHook = makeSetupHook {
     name = "dotnet-fixup-hook";
     substitutions = {
       dotnetRuntime = if (dotnet-runtime != null) then dotnet-runtime else null;
-      wrapperPath = lib.makeBinPath [
-        which
-        coreutils
-      ];
+      wrapperPath = lib.optionals (!stdenv.hostPlatform.isWindows) (
+        lib.makeBinPath [
+          which
+          coreutils
+        ]
+      );
     };
   } ./dotnet-fixup-hook.sh;
 }
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index d0db3301ea9b..429e8d3d679f 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -111,22 +111,23 @@ mkWrapper type (
     nativeBuildInputs =
       [
         makeWrapper
+        xmlstarlet
       ]
       ++ lib.optional stdenv.hostPlatform.isWindows unzip
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+      ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
       ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
-        xmlstarlet
         sigtool
       ];
 
-    buildInputs = [
-      stdenv.cc.cc
-      zlib
-      icu
-      libkrb5
-      curl
-      xmlstarlet
-    ] ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
+    buildInputs =
+      lib.optionals (!stdenv.hostPlatform.isWindows) [
+        stdenv.cc.cc
+        zlib
+        icu
+        libkrb5
+        curl
+      ]
+      ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
 
     src = fetchurl (
       srcs.${hostRid} or (throw "Missing source (url and hash) for host RID: ${hostRid}")
diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index f7fedebdf1d8..fb9a13f22946 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -1,7 +1,6 @@
 dotnetPackages:
 {
   buildEnv,
-  makeWrapper,
   lib,
   symlinkJoin,
   callPackage,
@@ -32,7 +31,6 @@ mkWrapper "sdk" (buildEnv {
     "templates"
   ];
   ignoreCollisions = true;
-  nativeBuildInputs = [ makeWrapper ];
   postBuild =
     ''
       mkdir -p "$out"/share/dotnet
diff --git a/pkgs/development/compilers/dotnet/nuget-package-hook.nix b/pkgs/development/compilers/dotnet/nuget-package-hook.nix
index 1d00e1d781a1..22e4e8952818 100644
--- a/pkgs/development/compilers/dotnet/nuget-package-hook.nix
+++ b/pkgs/development/compilers/dotnet/nuget-package-hook.nix
@@ -1,14 +1,11 @@
 {
   makeSetupHook,
-  unzip,
-  zip,
-  xmlstarlet,
-  strip-nondeterminism,
+  buildPackages,
 }:
 makeSetupHook {
   name = "nuget-package-hook";
   substitutions = {
-    inherit unzip zip xmlstarlet;
-    stripNondeterminism = strip-nondeterminism;
+    inherit (buildPackages) unzip zip xmlstarlet;
+    stripNondeterminism = buildPackages.strip-nondeterminism;
   };
 } ./nuget-package-hook.sh
diff --git a/pkgs/development/compilers/dotnet/sigtool.nix b/pkgs/development/compilers/dotnet/sigtool.nix
index 04e0d5215098..e45b36092866 100644
--- a/pkgs/development/compilers/dotnet/sigtool.nix
+++ b/pkgs/development/compilers/dotnet/sigtool.nix
@@ -1,5 +1,5 @@
 {
-  cctools,
+  buildPackages,
   darwin,
   fetchFromGitHub,
   makeWrapper,
@@ -24,6 +24,6 @@ darwin.sigtool.overrideAttrs (old: {
     + ''
       wrapProgram $out/bin/codesign \
         --set-default CODESIGN_ALLOCATE \
-          "${cctools}/bin/${cctools.targetPrefix}codesign_allocate"
+          "${buildPackages.cctools}/bin/${buildPackages.cctools.targetPrefix}codesign_allocate"
     '';
 })
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 28962dcea12d..2f4db6dbaec5 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -14,7 +14,7 @@
   swiftPackages,
   darwin,
   icu,
-  lndir,
+  buildPackages,
   substituteAll,
   nugetPackageHook,
   xmlstarlet,
@@ -44,7 +44,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional (type == "sdk") (substituteAll {
       src = ./dotnet-sdk-setup-hook.sh;
-      inherit lndir xmlstarlet;
+      inherit (buildPackages) xmlstarlet;
+      inherit (buildPackages.xorg) lndir;
     });
 
   propagatedSandboxProfile = toString unwrapped.__propagatedSandboxProfile;
