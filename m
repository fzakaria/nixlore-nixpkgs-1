From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.universal-remote-card: 3.9.4 -> 4.0.0, rename
Date: Thu, 05 Sep 2024 09:00:34 +0000
Message-ID: <339743.patch.f38abcc7a40f@nixpkgs.nixlore.dev>
In-Reply-To: <339743@nixpkgs.nixlore.dev>
References: <339743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339743/commits/f38abcc7a40f8c7628386807c53d58478fa28877
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../android-tv-card/default.nix               | 39 -------------------
 .../android-tv-card/dont-call-git.patch       | 17 --------
 .../custom-lovelace-modules/default.nix       | 14 +++++--
 .../universal-remote-card/default.nix         | 39 +++++++++++++++++++
 .../universal-remote-card/dont-call-git.patch | 17 ++++++++
 5 files changed, 67 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/default.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/dont-call-git.patch
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/dont-call-git.patch

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/default.nix
deleted file mode 100644
index 270f979bae86..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "android-tv-card";
-  version = "3.9.4";
-
-  src = fetchFromGitHub {
-    owner = "Nerwyn";
-    repo = "android-tv-card";
-    rev = version;
-    hash = "sha256-I50WNH/OL7O6YrZ0yf+uPJc05STJrjP8DS/wfaSBTHU=";
-  };
-
-  patches = [ ./dont-call-git.patch ];
-
-  npmDepsHash = "sha256-cuc7+QziclvJWp7MncLjkzfub5UbWYPVoUC/DZfs38g=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/android-tv-card.min.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "android-tv-card.min.js";
-
-  meta = with lib; {
-    description = "Universal Customizable TV Remote Card, with HA actions, super configurable touchpad, slider, haptics, and keyboard";
-    homepage = "https://github.com/Nerwyn/android-tv-card";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/dont-call-git.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/dont-call-git.patch
deleted file mode 100644
index ad409a30dc26..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/android-tv-card/dont-call-git.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/webpack.config.js b/webpack.config.js
-index 469ffe1..3233c4b 100644
---- a/webpack.config.js
-+++ b/webpack.config.js
-@@ -1,11 +1,7 @@
- const path = require('path');
- const { execSync } = require('child_process');
- 
--let env =
--	execSync('git branch --show-current').toString().trim() == 'main'
--		? 'production'
--		: 'development';
--env = 'production';
-+let env = 'production';
- 
- module.exports = {
- 	mode: env,
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index f716973d14b9..6271c3681bb1 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -1,9 +1,10 @@
-{ callPackage
+{
+  lib,
+  pkgs,
+  callPackage,
 }:
 
 {
-  android-tv-card = callPackage ./android-tv-card { };
-
   apexcharts-card = callPackage ./apexcharts-card { };
 
   atomic-calendar-revive = callPackage ./atomic-calendar-revive { };
@@ -32,7 +33,14 @@
 
   template-entity-row = callPackage ./template-entity-row { };
 
+  universal-remote-card = callPackage ./universal-remote-card { };
+
   valetudo-map-card = callPackage ./valetudo-map-card { };
 
   zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmap { };
 }
+// lib.optionalAttrs pkgs.config.allowAliases {
+  android-tv-card =
+    lib.warn "`home-assistant-custom-lovelace-modules.android-tv-card` has been renamed to `universal-remote-card`"
+    pkgs.home-assistant-custom-lovelace-modules.universal-remote-card;
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
new file mode 100644
index 000000000000..97ef82f9cf9a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "universal-remote-card";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Nerwyn";
+    repo = "android-tv-card";
+    rev = version;
+    hash = "sha256-vQfXsEMYPga816X8eGYdjgpou38KfMtLcKjIGkT25xU=";
+  };
+
+  patches = [ ./dont-call-git.patch ];
+
+  npmDepsHash = "sha256-lFpgO/5JEmnl1wXLuy/OqncxPSx96BTydbprGEN+feM=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/universal-remote-card.min.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "universal-remote-card.min.js";
+
+  meta = with lib; {
+    description = "Completely customizable universal remote card for Home Assistant. Supports multiple platforms out of the box";
+    homepage = "https://github.com/Nerwyn/android-tv-card";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/dont-call-git.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/dont-call-git.patch
new file mode 100644
index 000000000000..ad409a30dc26
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/dont-call-git.patch
@@ -0,0 +1,17 @@
+diff --git a/webpack.config.js b/webpack.config.js
+index 469ffe1..3233c4b 100644
+--- a/webpack.config.js
++++ b/webpack.config.js
+@@ -1,11 +1,7 @@
+ const path = require('path');
+ const { execSync } = require('child_process');
+ 
+-let env =
+-	execSync('git branch --show-current').toString().trim() == 'main'
+-		? 'production'
+-		: 'development';
+-env = 'production';
++let env = 'production';
+ 
+ module.exports = {
+ 	mode: env,
