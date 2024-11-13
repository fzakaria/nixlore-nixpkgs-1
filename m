From: "Rahul Rameshbabu" <sergeantsagara@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] globalprotect-openconnect: Reformat expressions using RFC style
Date: Wed, 13 Nov 2024 21:47:35 +0000
Message-ID: <355758.patch.b6bac07973d4@nixpkgs.nixlore.dev>
In-Reply-To: <355758@nixpkgs.nixlore.dev>
References: <355758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355758/commits/b6bac07973d4599fc86f8abc5c565a8bfc58edc7
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original work did not use the new nixfmt style.

Signed-off-by: Rahul Rameshbabu <sergeantsagara@protonmail.com>
---
 .../services/networking/globalprotect-vpn.nix |  7 +++++-
 .../globalprotect-openconnect/default.nix     | 24 +++++++++++++++----
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
index 87ce8a5e142f..626a9cd0130d 100644
--- a/nixos/modules/services/networking/globalprotect-vpn.nix
+++ b/nixos/modules/services/networking/globalprotect-vpn.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.globalprotect;
 
diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
index 5b00de2fda85..a80f06768022 100644
--- a/pkgs/tools/networking/globalprotect-openconnect/default.nix
+++ b/pkgs/tools/networking/globalprotect-openconnect/default.nix
@@ -1,5 +1,13 @@
-{ stdenv, lib, fetchurl
-, cmake, qtwebsockets, qtwebengine, qtkeychain, wrapQtAppsHook, openconnect
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  qtwebsockets,
+  qtwebengine,
+  qtkeychain,
+  wrapQtAppsHook,
+  openconnect,
 }:
 
 stdenv.mkDerivation rec {
@@ -11,9 +19,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-vhvVKESLbqHx3XumxbIWOXIreDkW3yONDMXMHxhjsvk=";
   };
 
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
 
-  buildInputs = [ openconnect qtwebsockets qtwebengine qtkeychain ];
+  buildInputs = [
+    openconnect
+    qtwebsockets
+    qtwebengine
+    qtkeychain
+  ];
 
   patchPhase = ''
     substituteInPlace GPService/gpservice.h \
