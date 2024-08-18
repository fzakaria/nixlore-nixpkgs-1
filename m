From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] htop-nvim: rewrite
Date: Sun, 18 Aug 2024 03:13:55 +0000
Message-ID: <335500.patch.890fec4fbee5@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/890fec4fbee56ecbc92c3e4e8b619635c27d7c6c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- remove rec
- fix version
- remove references to by-name
- remove nested with
---
 pkgs/by-name/ht/htop-vim/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ht/htop-vim/package.nix b/pkgs/by-name/ht/htop-vim/package.nix
index 6dfb72c8ca75..30df1ab03886 100644
--- a/pkgs/by-name/ht/htop-vim/package.nix
+++ b/pkgs/by-name/ht/htop-vim/package.nix
@@ -1,21 +1,25 @@
-{ lib, htop, fetchFromGitHub }:
+{
+  lib,
+  fetchFromGitHub,
+  htop,
+}:
 
-htop.overrideAttrs (oldAttrs: rec {
+htop.overrideAttrs (oldAttrs: {
   pname = "htop-vim";
-  version = "unstable-2023-02-16";
+  version = "0-unstable-2023-02-16";
 
   src = fetchFromGitHub {
     owner = "KoffeinFlummi";
-    repo = pname;
+    repo = "htop-vim";
     rev = "b2b58f8f152343b70c33b79ba51a298024278621";
     hash = "sha256-ZfdBAlnjoy8g6xwrR/i2+dGldMOfLlX6DRlNqB8pkGM=";
   };
 
-  meta = with lib; {
+  meta = {
     inherit (oldAttrs.meta) platforms license;
     description = "Interactive process viewer for Linux, with vim-style keybindings";
     homepage = "https://github.com/KoffeinFlummi/htop-vim";
-    maintainers = with maintainers; [ thiagokokada ];
+    maintainers = with lib.maintainers; [ thiagokokada ];
     mainProgram = "htop";
   };
 })
