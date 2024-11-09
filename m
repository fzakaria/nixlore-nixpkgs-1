From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wipeout-rewrite: nixfmt
Date: Sat, 09 Nov 2024 00:33:25 +0000
Message-ID: <354647.patch.fdc5d84e66a1@nixpkgs.nixlore.dev>
In-Reply-To: <354647@nixpkgs.nixlore.dev>
References: <354647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354647/commits/fdc5d84e66a1c0a5b4db9e4af6fee35f8e42ee08
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wipeout-rewrite/default.nix | 31 ++++++++++++++------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/games/wipeout-rewrite/default.nix b/pkgs/games/wipeout-rewrite/default.nix
index 99e7d9b9d31c..d42b942cc051 100644
--- a/pkgs/games/wipeout-rewrite/default.nix
+++ b/pkgs/games/wipeout-rewrite/default.nix
@@ -1,11 +1,12 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, makeWrapper
-, Foundation
-, glew
-, SDL2
-, writeShellScript
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  Foundation,
+  glew,
+  SDL2,
+  writeShellScript,
 }:
 
 let
@@ -39,12 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [
-    glew
-    SDL2
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Foundation
-  ];
+  buildInputs =
+    [
+      glew
+      SDL2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Foundation
+    ];
 
   installPhase = ''
     runHook preInstall
