From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-terminal: fix cross compilation, format with nixfmt
Date: Fri, 29 Nov 2024 18:30:39 +0000
Message-ID: <360189.patch.2eaa53ac8ceb@nixpkgs.nixlore.dev>
In-Reply-To: <360189@nixpkgs.nixlore.dev>
References: <360189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360189/commits/2eaa53ac8ceb7556dd4c82c37a1c458ef5424dd9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-terminal/default.nix | 33 +++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/mate/mate-terminal/default.nix b/pkgs/desktops/mate/mate-terminal/default.nix
index fa08aa326411..0007d5e0b40d 100644
--- a/pkgs/desktops/mate/mate-terminal/default.nix
+++ b/pkgs/desktops/mate/mate-terminal/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, gettext
-, itstool
-, libxml2
-, mate-desktop
-, dconf
-, vte
-, pcre2
-, wrapGAppsHook3
-, mateUpdateScript
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  libxml2,
+  mate-desktop,
+  dconf,
+  vte,
+  pcre2,
+  wrapGAppsHook3,
+  mateUpdateScript,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,16 +24,18 @@ stdenv.mkDerivation rec {
     sha256 = "8TXrGp4q4ieY7LLcGRT9tM/XdOa7ZcAVK+N8xslGnpI=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     gettext
     itstool
     pkg-config
+    libxml2 # xmllint
     wrapGAppsHook3
   ];
 
   buildInputs = [
     dconf
-    libxml2
     mate-desktop
     pcre2
     vte
