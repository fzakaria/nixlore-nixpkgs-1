From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision: Fix WMR build
Date: Wed, 16 Oct 2024 15:43:21 +0000
Message-ID: <346572.c2417219038@nixpkgs.nixlore.dev>
In-Reply-To: <346572@nixpkgs.nixlore.dev>
References: <346572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346572#issuecomment-2417219038
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 543e26ea5eb6..223d81992b7e 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -1,8 +1,6 @@
 {
-  lib,
   buildFHSEnv,
   envision-unwrapped,
-  makeWrapper,
 }:
 
 buildFHSEnv {
@@ -12,8 +10,6 @@ buildFHSEnv {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ makeWrapper ];
-
   # TODO: I'm pretty suspicious of this list of additonal required dependencies. Are they all really needed?
   targetPkgs =
     pkgs:
@@ -28,7 +24,7 @@ buildFHSEnv {
     )
     ++ (
       # OpenComposite dependencies
-      pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs ++ [ pkgs.boost ]
+      pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs ++ [ pkgs.boost186 ]
     )
     ++ (
       # Monado dependencies
@@ -102,9 +98,6 @@ buildFHSEnv {
     ln -s ${envision-unwrapped}/share/icons $out/share
     ln -s ${envision-unwrapped}/share/applications/org.gabmus.envision.desktop $out/share/applications
     ln -s ${envision-unwrapped}/share/metainfo/org.gabmus.envision.appdata.xml $out/share/metainfo
-
-    wrapProgram $out/bin/envision \
-      --add-flags "-d"
   '';
 
   runScript = "envision";

```
