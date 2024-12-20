From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: 0.43.8 -> 0.44.0
Date: Fri, 20 Dec 2024 11:31:34 +0000
Message-ID: <366778.patch.23e8a8f66320@nixpkgs.nixlore.dev>
In-Reply-To: <366778@nixpkgs.nixlore.dev>
References: <366778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366778/commits/23e8a8f66320367a86d5fd22416c111127a23375
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 5a6135a4f3f9..58195f1454b9 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -1,15 +1,23 @@
-{ lib, fetchurl, appimageTools, makeWrapper, commandLineArgs ? "" }:
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  nix-update-script,
+  commandLineArgs ? "",
+}:
 
 let
   pname = "anytype";
-  version = "0.43.8";
+  version = "0.44.0";
   name = "Anytype-${version}";
   src = fetchurl {
     url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
-    hash = "sha256-inqJvx5K/k97X50E0FYlzJDKqrVjAU6ZKIVdCWHr8NI=";
+    hash = "sha256-+Ae0xH6ipNZgIVrrAmgeG8bibm/I3NLiDMzS+fwf9RQ=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in appimageTools.wrapType2 {
+in
+appimageTools.wrapType2 {
   inherit pname version src;
 
   nativeBuildInputs = [ makeWrapper ];
@@ -29,6 +37,17 @@ in appimageTools.wrapType2 {
     done
   '';
 
+  passthru.updateScript = nix-update-script {
+    # Prevent updating to versions with '-' in them.
+    # Necessary since Anytype uses Electron-based 'MAJOR.MINOR.PATCH(-{alpha,beta})?' versioning scheme where each
+    #  {alpha,beta} version increases the PATCH version, releasing a new full release version in GitHub instead of a
+    #  pre-release version.
+    extraArgs = [
+      "--version-regex"
+      "[^-]*"
+    ];
+  };
+
   meta = with lib; {
     description = "P2P note-taking tool";
     homepage = "https://anytype.io/";
