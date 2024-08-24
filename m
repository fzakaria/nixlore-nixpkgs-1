From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teck-programmer: drop
Date: Sat, 24 Aug 2024 03:18:26 +0000
Message-ID: <336929.patch.118df3852d65@nixpkgs.nixlore.dev>
In-Reply-To: <336929@nixpkgs.nixlore.dev>
References: <336929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336929/commits/118df3852d650c74c5b08157139d24b02ea097e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken in both master and release-24.05.
---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/main-programs.nix           |  1 -
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 24 -------------------
 pkgs/development/node-packages/overrides.nix  |  6 -----
 .../linux/teck-udev-rules/default.nix         | 22 -----------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 ----
 8 files changed, 2 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/teck-udev-rules/default.nix

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 2f3cbaddec61..5fc7024a1cc7 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -155,6 +155,7 @@ mapAliases {
   surge = pkgs.surge-cli; # Added 2023-09-08
   inherit (pkgs) svelte-language-server; # Added 2024-05-12
   swagger = throw "swagger was removed because it was broken and abandoned upstream"; # added 2023-09-09
+  teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
   tedicross = throw "tedicross was removed because it was broken"; # added 2023-09-09
   inherit (pkgs) terser; # Added 2023-08-31
   inherit (pkgs) textlint; # Added 2024-05-13
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index b2425ac52962..1ad182423747 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -48,7 +48,6 @@
   purty = "purty";
   pscid = "pscid";
   remod-cli = "remod";
-  teck-programmer = "teck-firmware-upgrade";
   vscode-json-languageserver = "vscode-json-languageserver";
   webtorrent-cli = "webtorrent";
 }
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 3320773ea7ae..d92def62f928 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -195,7 +195,6 @@
 , "svelte-check"
 , "svgo"
 , "tailwindcss"
-, "teck-programmer"
 , "tern"
 , "thelounge-plugin-closepms"
 , "thelounge-plugin-giphy"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 031f01296ea9..a0d1a5020264 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -84174,30 +84174,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  teck-programmer = nodeEnv.buildNodePackage {
-    name = "teck-programmer";
-    packageName = "teck-programmer";
-    version = "1.1.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/teck-programmer/-/teck-programmer-1.1.1.tgz";
-      sha512 = "bfg3TwaPBG/R2FGPyUQD/MDhWcdqvuflBzI5VsQPJD/EuPnCE/rUPKXaLvhDaz2szzz8xYcv+t10yhKuX5PYWA==";
-    };
-    dependencies = [
-      sources."node-addon-api-4.3.0"
-      sources."node-gyp-build-4.8.1"
-      sources."q-1.5.1"
-      sources."usb-1.9.2"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Programmer for TECK keyboards.";
-      homepage = "https://github.com/m-ou-se/teck-programmer";
-      license = "GPL-3.0+";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   tern = nodeEnv.buildNodePackage {
     name = "tern";
     packageName = "tern";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 355e262ab06f..94e4c1961a26 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -332,12 +332,6 @@ final: prev: {
     };
   };
 
-  teck-programmer = prev.teck-programmer.override ({ meta, ... }: {
-    nativeBuildInputs = [ final.node-gyp-build ];
-    buildInputs = [ pkgs.libusb1 ];
-    meta = meta // { license = lib.licenses.gpl3Plus; };
-  });
-
   thelounge-plugin-closepms = prev.thelounge-plugin-closepms.override {
     nativeBuildInputs = [ pkgs.node-pre-gyp ];
   };
diff --git a/pkgs/os-specific/linux/teck-udev-rules/default.nix b/pkgs/os-specific/linux/teck-udev-rules/default.nix
deleted file mode 100644
index e0beb09e02ee..000000000000
--- a/pkgs/os-specific/linux/teck-udev-rules/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, stdenv, teck-programmer }:
-
-stdenv.mkDerivation {
-  pname = "teck-udev-rules";
-  version = lib.getVersion teck-programmer;
-
-  inherit (teck-programmer) src;
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install 40-teck.rules -D -t $out/etc/udev/rules.d/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "udev rules for TECK keyboards";
-    inherit (teck-programmer.meta) license;
-    maintainers = [ lib.maintainers.bbjubjub ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a849bfe76f05..a25e32b61df0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1457,6 +1457,7 @@ mapAliases ({
   taplo-lsp = taplo; # Added 2022-07-30
   taro = taproot-assets; # Added 2023-07-04
   tdesktop = telegram-desktop; # Added 2023-04-07
+  teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
   telegram-cli = throw "telegram-cli was removed because it was broken and abandoned upstream"; # Added 2023-07-28
   teleport_11 = throw "teleport 11 has been removed as it is EOL. Please upgrade to Teleport 12 or later"; # Added 2023-11-27
   teleport_12 = throw "teleport 12 has been removed as it is EOL. Please upgrade to Teleport 13 or later"; # Added 2024-02-04
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6f1d62adacd..40968ccb95ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13088,8 +13088,6 @@ with pkgs;
 
   teavpn2 = callPackage ../tools/networking/teavpn2 { };
 
-  inherit (nodePackages) teck-programmer;
-
   ted = callPackage ../tools/typesetting/ted { };
 
   teamviewer = libsForQt5.callPackage ../applications/networking/remote/teamviewer { };
@@ -27247,8 +27245,6 @@ with pkgs;
   # FIXME: `tcp-wrapper' is actually not OS-specific.
   tcp_wrappers = callPackage ../os-specific/linux/tcp-wrappers { };
 
-  teck-udev-rules = callPackage ../os-specific/linux/teck-udev-rules { };
-
   tiptop = callPackage ../os-specific/linux/tiptop { };
 
   tpacpi-bat = callPackage ../os-specific/linux/tpacpi-bat { };
