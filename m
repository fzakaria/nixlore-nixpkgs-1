From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpinyin: 2.10.0 -> 2.10.1
Date: Sun, 04 May 2025 05:20:25 +0000
Message-ID: <404051.patch.1a139cb8557f@nixpkgs.nixlore.dev>
In-Reply-To: <404051@nixpkgs.nixlore.dev>
References: <404051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404051/commits/1a139cb8557fabb19063144c2f737635bcf989c0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libpinyin/libpinyin/compare/refs/tags/2.10.0...refs/tags/2.10.1
---
 pkgs/by-name/li/libpinyin/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpinyin/package.nix b/pkgs/by-name/li/libpinyin/package.nix
index beec0a4a8cd5..efb426af5709 100644
--- a/pkgs/by-name/li/libpinyin/package.nix
+++ b/pkgs/by-name/li/libpinyin/package.nix
@@ -7,6 +7,7 @@
   glib,
   db,
   pkg-config,
+  nix-update-script,
 }:
 
 let
@@ -15,15 +16,15 @@ let
     hash = "sha256-WcaOidQ/+F9aMJSJSZy83igtKwS9kYiHNIhLfe/LEVU=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libpinyin";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "libpinyin";
     repo = "libpinyin";
-    tag = version;
-    hash = "sha256-WUC1l+8q4TYDVbKwwk9lG5Wc5DM52BaZefcre0WQoBE=";
+    tag = finalAttrs.version;
+    hash = "sha256-bvPxbi/QwRQ5fFgVKC9kdqY/wbZApZaaIYXozQtHprY=";
   };
 
   postUnpack = ''
@@ -42,6 +43,8 @@ stdenv.mkDerivation rec {
     db
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Library for intelligent sentence-based Chinese pinyin input method";
     homepage = "https://github.com/libpinyin/libpinyin";
@@ -52,4 +55,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
