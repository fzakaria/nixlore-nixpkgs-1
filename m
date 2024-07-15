From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] efibootmgr: add updateScript
Date: Mon, 15 Jul 2024 17:45:10 +0000
Message-ID: <327436.patch.0eff84bc0066@nixpkgs.nixlore.dev>
In-Reply-To: <327436@nixpkgs.nixlore.dev>
References: <327436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327436/commits/0eff84bc006626b986437ae72dae22de601e0f23
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index c81f5123c67a..e88936cc0863 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   efivar,
+  nix-update-script,
   popt,
 }:
 
@@ -32,6 +33,10 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "prefix=${placeholder "out"}" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Linux user-space application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager";
     homepage = "https://github.com/rhboot/efibootmgr";
