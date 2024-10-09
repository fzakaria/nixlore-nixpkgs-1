From: "Dmitry Chermnykh" <27727194+chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: 4.1.0 -> 4.2.0
Date: Wed, 09 Oct 2024 07:09:41 +0000
Message-ID: <347433.patch.fada2c7db258@nixpkgs.nixlore.dev>
In-Reply-To: <347433@nixpkgs.nixlore.dev>
References: <347433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347433/commits/fada2c7db25846b3f7d971e6c468b1c00d0088b6
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/UltimateHackingKeyboard/agent/releases/tag/v4.2.0
---
 pkgs/os-specific/linux/uhk-agent/default.nix | 30 +++++++++++---------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index 8177c7d1efda..57f104e2ac36 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -1,23 +1,24 @@
-{ lib
-, stdenv
-, stdenvNoCC
-, fetchurl
-, appimageTools
-, electron
-, makeWrapper
-, asar
-, autoPatchelfHook
-, libusb1
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  appimageTools,
+  electron,
+  makeWrapper,
+  asar,
+  autoPatchelfHook,
+  libusb1,
 }:
 
 let
   pname = "uhk-agent";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-5VzUSuq+yc8HXSILMg24w/hbwasf4jq0H0wte9Mw+nY=";
+    sha256 = "sha256-LemTr18Q5p6t4DKgWKzVDp92ec7E6MxHVOx7tOo8G5I=";
   };
 
   appimageContents = appimageTools.extract {
@@ -72,7 +73,10 @@ stdenvNoCC.mkDerivation {
     description = "Agent is the configuration application of the Ultimate Hacking Keyboard";
     homepage = "https://github.com/UltimateHackingKeyboard/agent";
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ ngiger nickcao ];
+    maintainers = with maintainers; [
+      ngiger
+      nickcao
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
