From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: unbreak by removing vala-lint dependency
Date: Wed, 22 Nov 2023 16:04:48 +0000
Message-ID: <269200.c1823051730@nixpkgs.nixlore.dev>
In-Reply-To: <269200@nixpkgs.nixlore.dev>
References: <269200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269200#issuecomment-1823051730
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the vala-lint issue is more likely caused by glib update, this can probably be used for bisecting
```diff
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index c11f6b8432bc..74b0f85e3bde 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -19,6 +19,7 @@
 , darwin
 , makeHardcodeGsettingsPatch
 , testers
+, buildDocs ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic
 }:
 
 assert stdenv.isLinux -> util-linuxMinimal != null;
@@ -45,7 +46,7 @@ let
     ln -sr -t "''${!outputInclude}/include/" "''${!outputInclude}"/lib/*/include/* 2>/dev/null || true
   '';
 
-  buildDocs = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic;
+  # buildDocs = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/tools/vala-lint/default.nix b/pkgs/development/tools/vala-lint/default.nix
index 063563da3790..a51ccb211a09 100644
--- a/pkgs/development/tools/vala-lint/default.nix
+++ b/pkgs/development/tools/vala-lint/default.nix
@@ -10,8 +10,15 @@
 , gettext
 , wrapGAppsHook
 , unstableGitUpdater
+, replaceDependency
 }:
 
+let
+  glib' = ((glib.overrideAttrs (attrs: { src = /home/bobby285271/glib; })).override { buildDocs = false; });
+
+  replaceDependencies = drv: replaceList: builtins.foldl' (acc: deps: replaceDependency (deps // { drv = acc; })) (lib.getDev drv) replaceList;
+  substGlib = builtins.map (drv: if drv == glib then glib' else replaceDependencies drv [ { oldDependency = glib.dev; newDependency = glib'.dev; } { oldDependency = glib.out; newDependency = glib'.out; } ]);
+in
 stdenv.mkDerivation rec {
   pname = "vala-lint";
   version = "unstable-2023-05-25";
@@ -23,7 +30,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OnBeiYm83XjAezHEBEA2LvJ5ErVOyKclXJcS0cYaLIg=";
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = substGlib [
     gettext
     meson
     ninja
@@ -32,7 +39,7 @@ stdenv.mkDerivation rec {
     wrapGAppsHook
   ];
 
-  buildInputs = [
+  buildInputs = substGlib [
     glib
   ];
```
