From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sun, 24 Dec 2023 11:09:19 +0000
Message-ID: <274692.r1795555844@nixpkgs.nixlore.dev>
In-Reply-To: <274692@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#pullrequestreview-1795555844
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe apply this diff to get rid of pre28: 

```diff
diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
index 9b6f116795c6..ef4fb128e1ed 100644
--- a/pkgs/data/fonts/iosevka/comfy.nix
+++ b/pkgs/data/fonts/iosevka/comfy.nix
@@ -32,9 +32,9 @@ let
     let superBuildNpmPackage = buildNpmPackage; in
     (iosevka.override {
       inherit set privateBuildPlan;
-      pre28 = true;
       buildNpmPackage = args: superBuildNpmPackage
         (args // {
+          pname = "iosevka-${set}";
           inherit version;
 
           src = fetchFromGitHub {
diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 5f0db01e275e..b0bbad75046a 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -48,17 +48,13 @@
 , extraParameters ? null
   # Custom font set name. Required if any custom settings above.
 , set ? null
-, pre28 ? false
 }:
 
 assert (privateBuildPlan != null) -> set != null;
 assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
-  pname =
-    if !pre28
-    then if set != null then "Iosevka${set}" else "Iosevka"
-    else if set != null then "iosevka-${set}" else "iosevka";
+  pname = if set != null then "Iosevka${set}" else "Iosevka";
 
   version = "28.0.0";
 
```
