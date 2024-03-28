From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Thu, 28 Mar 2024 23:16:38 +0000
Message-ID: <298921.c2026301976@nixpkgs.nixlore.dev>
In-Reply-To: <298921@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#issuecomment-2026301976
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also no expert by all means :)
I just thought about something along the lines:
```bash
--- default.nix.orig	2024-03-29 00:07:31.631528762 +0100
+++ default.nix	2024-03-29 00:02:42.916661344 +0100
@@ -1,4 +1,9 @@
-{ pkgs, lib, stdenvNoCC }:
+{
+  pkgs,
+  lib,
+  stdenvNoCC,
+  background ? null
+}:

 stdenvNoCC.mkDerivation rec {
   pname = "sddm-sugar-dark";
@@ -16,6 +21,11 @@
   installPhase = ''
     mkdir -p $out/share/sddm/themes
     cp -r $src $out/share/sddm/themes/sugar-dark
+
+    ${lib.optionalString (background != null) ''
+      rm $out/share/sddm/themes/sugar-dark/Background.jpg
+      cp ${background} $out/share/sddm/themes/sugar-dark/Background.jpg
+    ''}
   '';

   meta = with lib; {
```

[default.txt](https://github.com/NixOS/nixpkgs/files/14796378/default.txt)

Does that work?
If you would want to be able to use images other than `.jpg` you could just copy that image and then use `sed` to replace `Background="Background.jpg"` in theme.conf with the new image name.
