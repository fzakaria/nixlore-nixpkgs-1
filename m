From: "Keith Dietz" <keith.dietz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Format default.nix for nemodex-usb-flasher
Date: Sat, 14 Dec 2024 06:29:04 +0000
Message-ID: <365124.patch.c90dd1eaf8b4@nixpkgs.nixlore.dev>
In-Reply-To: <365124@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124/commits/c90dd1eaf8b4794f543eb32c9823c4e97d96ba8c
X-GitHub-Login: Echo1429
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nemodex-usb-flasher/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/nemodex-usb-flasher/default.nix b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
index 74737af2df8f..10906506cb58 100644
--- a/pkgs/applications/misc/nemodex-usb-flasher/default.nix
+++ b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
@@ -1,7 +1,7 @@
 { pkgs ? import (builtins.fetchTarball {
   url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
   sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
-}) {} }:
+}) { } }:
 
 pkgs.stdenv.mkDerivation {
   pname = "nemodex-usb-flasher";
@@ -9,10 +9,7 @@ pkgs.stdenv.mkDerivation {
 
   src = ./.;
 
-  nativeBuildInputs = [
-    pkgs.python3
-    pkgs.makeWrapper
-  ];
+  nativeBuildInputs = [ pkgs.python3 pkgs.makeWrapper ];
 
   buildInputs = [
     pkgs.python3Packages.tkinter
