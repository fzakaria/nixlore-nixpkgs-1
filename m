From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keepassxc on Darwin (`error: use of undeclared identifier 'NSAppearanceNameDarkAqua'`)
Date: Sun, 22 Oct 2023 20:05:38 +0000
Message-ID: <262795.c1774186631@nixpkgs.nixlore.dev>
In-Reply-To: <262795@nixpkgs.nixlore.dev>
References: <262795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262795#issuecomment-1774186631
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to add `AppKit` to `buildInputs` does not have any effect:

```diff
diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
index 49406fc0114b..f67781299d05 100644
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -25,6 +25,7 @@
 , zlib
 
 , LocalAuthentication
+, AppKit
 
 , withKeePassBrowser ? true
 , withKeePassFDOSecrets ? true
@@ -119,6 +120,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) LocalAuthentication
   ++ lib.optional stdenv.isDarwin qtmacextras
+  ++ lib.optional stdenv.isDarwin AppKit
   ++ lib.optional stdenv.isLinux libusb1
   ++ lib.optional withKeePassX11 qtx11extras;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7e1d2d32506..aab16db6fba5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31498,7 +31498,7 @@ with pkgs;
   karlender = callPackage ../applications/office/karlender { };
 
   keepassxc = libsForQt5.callPackage ../applications/misc/keepassxc {
-    inherit (darwin.apple_sdk_11_0.frameworks) LocalAuthentication;
+    inherit (darwin.apple_sdk_11_0.frameworks) LocalAuthentication AppKit;
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
```
