From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-firewall-tools: don't use filesets
Date: Mon, 30 Dec 2024 17:53:40 +0000
Message-ID: <369459.patch.f6652684cc6f@nixpkgs.nixlore.dev>
In-Reply-To: <369459@nixpkgs.nixlore.dev>
References: <369459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369459/commits/f6652684cc6f7f193d297cd444e0995fbd0372e3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the installer tests.

See https://github.com/NixOS/nix/issues/11503 for more fileset-related nonsense.
---
 pkgs/by-name/ni/nixos-firewall-tool/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index 73b32608e89a..a896109aa6a4 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -6,13 +6,10 @@
   shellcheck-minimal,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   name = "nixos-firewall-tool";
 
-  src = lib.fileset.toSource {
-    root = ./.;
-    fileset = lib.fileset.fileFilter (file: !file.hasExt "nix") ./.;
-  };
+  src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
 
   strictDeps = true;
   buildInputs = [ bash ];
