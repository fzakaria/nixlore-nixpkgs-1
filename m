From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mucommander: format with nixfmt-rfc-style
Date: Thu, 31 Oct 2024 03:48:23 +0000
Message-ID: <352528.patch.7e81b14bd0b8@nixpkgs.nixlore.dev>
In-Reply-To: <352528@nixpkgs.nixlore.dev>
References: <352528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352528/commits/7e81b14bd0b80dd815b45d4217b31f65c74760ee
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/mucommander/default.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/file-managers/mucommander/default.nix b/pkgs/applications/file-managers/mucommander/default.nix
index 0a6ca746caee..978d295bfde3 100644
--- a/pkgs/applications/file-managers/mucommander/default.nix
+++ b/pkgs/applications/file-managers/mucommander/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gradle_7
-, makeWrapper
-, jdk
-, gsettings-desktop-schemas
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gradle_7,
+  makeWrapper,
+  jdk,
+  gsettings-desktop-schemas,
 }:
 
 let
@@ -28,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "revision = git.head().id" "revision = '${finalAttrs.version}'"
   '';
 
-  nativeBuildInputs = [ gradle makeWrapper ];
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
