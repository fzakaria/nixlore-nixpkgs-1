From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dialect: 2.4.2 -> 2.5.0
Date: Sun, 03 Nov 2024 07:48:28 +0000
Message-ID: <353294.patch.07f28cfa8064@nixpkgs.nixlore.dev>
In-Reply-To: <353294@nixpkgs.nixlore.dev>
References: <353294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353294/commits/07f28cfa8064e1895eab242653f1253af5726b0b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dialect-app/dialect/compare/2.4.2...2.5.0
---
 pkgs/by-name/di/dialect/package.nix | 45 +++++++++++++++--------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
index 929fe77cd971..0feb5836c6a1 100644
--- a/pkgs/by-name/di/dialect/package.nix
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -1,34 +1,35 @@
-{ lib
-, fetchFromGitHub
-, wrapGAppsHook4
-, python3
-, blueprint-compiler
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, glib
-, gtk4
-, gobject-introspection
-, gst_all_1
-, libsoup_3
-, glib-networking
-, libadwaita
-, libsecret
-, nix-update-script
+{
+  lib,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  python3,
+  blueprint-compiler,
+  desktop-file-utils,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk4,
+  gobject-introspection,
+  gst_all_1,
+  libsoup_3,
+  glib-networking,
+  libadwaita,
+  libsecret,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dialect";
-  version = "2.4.2";
+  version = "2.5.0";
   pyproject = false; # built with meson
 
   src = fetchFromGitHub {
     owner = "dialect-app";
     repo = "dialect";
-    rev = version;
+    rev = "refs/tags/${version}";
     fetchSubmodules = true;
-    hash = "sha256-DAhzvia5ut806rTc2iMuMrVKyYBSaAiMyC4rEOyU4x0=";
+    hash = "sha256-TWXJlzuSBy+Ij3s0KS02bh8vdXP10hQpgdz4QMTLf/Q=";
   };
 
   nativeBuildInputs = [
@@ -53,7 +54,7 @@ python3.pkgs.buildPythonApplication rec {
     libsecret
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     dbus-python
     gtts
     pygobject3
