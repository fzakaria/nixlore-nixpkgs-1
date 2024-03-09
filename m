From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] catppuccin-kde: Include patched Lightly theme
Date: Sat, 09 Mar 2024 14:23:03 +0000
Message-ID: <294507.patch.6b905d66fccd@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/6b905d66fccd610f208651657f2cb465dadc82c9
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-kde/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index 1472d76a33d7..a646cde27126 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -3,10 +3,12 @@
 , fetchFromGitHub
 , fetchpatch
 , writeShellApplication
+, lightly-plasma
 , gnutar
 , flavour ? "frappe"
 , accent ? "blue"
 , winDecStyle ? "modern"
+, withLightly ? true
 }:
 
 let
@@ -91,6 +93,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preBuild
 
     mkdir -p .local
+    ${lib.optionalString withLightly "cp --recursive --dereference --no-preserve=all '${lightly-plasma}'/* .local"}
     HOME="$PWD" ./install.sh '${toString options.flavour}' '${toString options.accent}' '${toString options.winDecStyle}'
 
     runHook postBuild
