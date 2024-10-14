From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] neovim-qt: use stdenvNoCC.mkDerivation
Date: Mon, 14 Oct 2024 17:14:20 +0000
Message-ID: <348577.patch.828accc0e369@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/828accc0e369a21f8ede7b77e98dd93150dfca2c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also replace `stdenv.hostPlatform.isDarwin` with
`stdenvNoCC.hostPlatform.isDarwin`,
since no compilation occurs in this package.

Part of #180841
---
 pkgs/by-name/ne/neovim-qt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
index 6251559eba27..c94c47720106 100644
--- a/pkgs/by-name/ne/neovim-qt/package.nix
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -1,12 +1,12 @@
-{ stdenv, libsForQt5, makeWrapper, neovim, neovim-qt-unwrapped }:
+{ stdenvNoCC, makeWrapper, neovim, neovim-qt-unwrapped }:
 
 let
   unwrapped = neovim-qt-unwrapped;
 in
-libsForQt5.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "neovim-qt";
   version = unwrapped.version;
-  buildCommand = if stdenv.hostPlatform.isDarwin then ''
+  buildCommand = if stdenvNoCC.hostPlatform.isDarwin then ''
     mkdir -p $out/Applications
     cp -r ${unwrapped}/bin/nvim-qt.app $out/Applications
 
