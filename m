From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Wed, 13 Dec 2023 13:04:45 +0000
Message-ID: <262789.c1853882072@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1853882072
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hacker1024 could you please assist me with updating Flutter version in your `flutter-from-source` branch?
> 
> I have created Nix flake based on your work (see [here](https://github.com/maximoffua/flutter.nix)). But I cannot understand how to update Flutter version, specifically these hash sums of artifacts. Can you give me a hint of how to obtain a download URL and a proper hash for every component from `artifacts/hashes.nix` and files in `lockfiles/stable/`?

@maximoffua 
I'm not sure myself as well. But I did manage to make a nix script to print the hashes after some modifications to the PR.

```patch
diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index d8b237cb1e16..9100f0939658 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -5,6 +5,7 @@
 , unzip
 
 , platform
+, archPlatform
 , flutter
 , hash
 }:
@@ -25,9 +26,13 @@ let
     # Use a version of Flutter with just enough capabilities to download
     # artifacts.
     supportedTargetPlatforms = [ ];
+
+    flutter = flutter.unwrapped.override {
+      inherit archPlatform;
+    };
   };
 in
-runCommand "flutter-artifacts-${platform}"
+runCommand "flutter-artifacts-${platform}-${archPlatform}"
 {
   nativeBuildInputs = [ xorg.lndir flutter' unzip ];
 
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index 4435c8fb6c76..cde029dba8a5 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -1,4 +1,4 @@
-{ hostPlatform
+{ archPlatform
 , buildDartApplication
 , git
 , which
@@ -35,7 +35,7 @@ buildDartApplication.override { inherit dart; } rec {
   '';
 
   dartEntryPoints."flutter_tools.snapshot" = "bin/flutter_tools.dart";
-  dartCompileFlags = [ "--define=NIX_FLUTTER_HOST_PLATFORM=${hostPlatform.system}" ];
+  dartCompileFlags = [ "--define=NIX_FLUTTER_HOST_PLATFORM=${archPlatform}" ];
 
   # The Dart wrapper launchers are useless for the Flutter tool - it is designed
   # to be launched from a snapshot by the SDK.
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 1e68a3b02a9e..0d21b6a00839 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -11,6 +11,7 @@
 , darwin
 , git
 , which
+, archPlatform ? stdenv.hostPlatform.system
 }:
 
 let
@@ -19,6 +20,7 @@ let
     flutterSrc = src;
     inherit patches;
     inherit pubspecLock;
+    inherit archPlatform;
   };
 
   unwrapped =
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 3dc67f4b6d7d..53aa489d74f6 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -51,6 +51,7 @@ let
       src = callPackage ./artifacts/fetch-artifacts.nix {
         inherit platform;
         flutter = callPackage ./wrapper.nix { inherit flutter; };
+        archPlatform = stdenv.hostPlatform.system;
         hash = artifactHashes.${platform}.${stdenv.hostPlatform.system} or "";
       };
     }));
```
(Note that this patch was made against commit 35900eb443e405aaa3aacfdf7a4435ead07c9d1c in the PR #263345)
this patch adds an `archPlatform` argument so this script is possible:

```nix
{pkgs ? import ./. {}}:
pkgs.callPackage (
  {
    callPackage,
    flutter,
    lib,
    symlinkJoin,
  }: let
    flutterPlatforms = [
      # "android"
      # "ios"
      # "web"
      "linux"
      # "windows"
      # "macos"
      # "fuchsia"
      # "universal"
    ];
    archPlatforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      # "aarch64-darwin"
    ];

    # After packaging a new flutter version, put it here.
    newFlutter = flutter;

    derivations =
      lib.foldl' (
        acc: flutterPlatform:
          acc
          ++ (map (archPlatform:
            callPackage ./pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix {
              platform = flutterPlatform;
              inherit archPlatform;
              hash = "";
            })
          archPlatforms)
      ) []
      flutterPlatforms;
  in
    # Only way I found to bulid multiple derivations...
    symlinkJoin {
      name = "evaluate-derivations";
      paths = derivations;
    }
) {}
```

put it in a nix file at the root of nixpkgs and run 
```
nix build --keep-going --impure -L --expr 'import ./test.nix'
```
it should fail several times and print the hashes.


I'll try to make an update script for this.
