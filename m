From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Mon, 06 May 2024 01:24:32 +0000
Message-ID: <309293.c2095049110@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2095049110
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this is a bug with electron 29? Does this happen with any other electron app?

It's electron 29. 30 doesn't work, and reverting to 28 fixes the crash on one of my machines, and the wayland lag on another.

```diff
diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index f07299b37cc3..9d805c513d05 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -5,11 +5,15 @@
 , makeWrapper
 , callPackage
 , addOpenGLRunpath
-, electron
+, electron_28
 , withTetrioPlus ? false
 , tetrio-plus ? null
 }:
 
+let
+  electron = electron_28;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "tetrio-desktop";
   version = "9.0.0";
```
