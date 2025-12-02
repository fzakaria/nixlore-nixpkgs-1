From: "MarcelRobitaille" <MarcelRobitaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: STM32CubeProgrammer
Date: Tue, 02 Dec 2025 20:25:17 +0000
Message-ID: <355181.c3603831919@nixpkgs.nixlore.dev>
In-Reply-To: <355181@nixpkgs.nixlore.dev>
References: <355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355181#issuecomment-3603831919
X-GitHub-Login: MarcelRobitaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cainanmahar Thanks very much. It's finally working for me. I did have to replace `wrapQtAppsHook` with `qt6Packages.wrapQtAppsHook`:

```diff
diff --git a/stm32cubeprogrammer.nix b/stm32cubeprogrammer.nix
index d78babe..2ada784 100644
--- a/stm32cubeprogrammer.nix
+++ b/stm32cubeprogrammer.nix
@@ -1,5 +1,5 @@
 # https://github.com/NixOS/nixpkgs/issues/355181#issuecomment-3595404667
-{ lib, stdenv, requireFile, autoPatchelfHook, unzip, openjdk, writeShellScript, buildFHSEnv, libusb1, glib, libz, libkrb5, openssl, xorg, icoutils, wrapQtAppsHook, qt6Packages, gtk3, pcsclite, wrapGAppsHook3, makeWrapper, copyDesktopItems, makeDesktopItem}:
+{ lib, stdenv, requireFile, autoPatchelfHook, unzip, openjdk, writeShellScript, buildFHSEnv, libusb1, glib, libz, libkrb5, openssl, xorg, icoutils, qt6Packages, gtk3, pcsclite, wrapGAppsHook3, makeWrapper, copyDesktopItems, makeDesktopItem}:

 let
   pname = "stm32cubeprog";
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     jdk
     unzip
-    wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
     wrapGAppsHook3
     copyDesktopItems
     autoPatchelfHook
```
