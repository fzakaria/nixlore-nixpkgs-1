From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dotnet: remove dynamicLinker/libPath from dotnet-configure-hook.sh
Date: Mon, 14 Oct 2024 00:56:56 +0000
Message-ID: <348390.patch.d34d082ec4db@nixpkgs.nixlore.dev>
In-Reply-To: <348390@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390/commits/d34d082ec4dbb672dab4bcc1b3d954eb260dcf26
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been unnecessary since d3ca5027fabc6f3c8df7849fcbb7afaa3903c17b
---
 .../dotnet/build-dotnet-module/hooks/default.nix    | 13 -------------
 .../hooks/dotnet-configure-hook.sh                  |  3 ---
 2 files changed, 16 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index a30b1b19fef7..2399efb43989 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -1,10 +1,7 @@
 {
   lib,
-  stdenv,
   which,
   coreutils,
-  zlib,
-  openssl,
   makeSetupHook,
   zip,
   # Passed from ../default.nix
@@ -14,16 +11,6 @@
 {
   dotnetConfigureHook = makeSetupHook {
     name = "dotnet-configure-hook";
-    substitutions = {
-      dynamicLinker = "${stdenv.cc}/nix-support/dynamic-linker";
-      libPath = lib.makeLibraryPath [
-        stdenv.cc.cc
-        stdenv.cc.libc
-        dotnet-sdk.passthru.icu
-        zlib
-        openssl
-      ];
-    };
   } ./dotnet-configure-hook.sh;
 
   dotnetBuildHook = makeSetupHook {
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 542f0af79f63..17b72a3c75ae 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -3,9 +3,6 @@ dotnetConfigureHook() {
 
     runHook preConfigure
 
-    local -r dynamicLinker=@dynamicLinker@
-    local -r libPath=@libPath@
-
     if [[ -n $__structuredAttrs ]]; then
         local dotnetProjectFilesArray=( "${dotnetProjectFiles[@]}" )
         local dotnetTestProjectFilesArray=( "${dotnetTestProjectFiles[@]}" )
