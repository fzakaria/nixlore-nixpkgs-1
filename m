From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: backport patch to fix memory corruption in rEFInd
Date: Mon, 23 Sep 2024 08:42:59 +0000
Message-ID: <343920.patch.b4f6bfc66f4e@nixpkgs.nixlore.dev>
In-Reply-To: <343920@nixpkgs.nixlore.dev>
References: <343920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343920/commits/b4f6bfc66f4e25a3b02e8ca4d04ea8f9f67e0b74
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnu-efi/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
index 7eb508f27ae9..56052cb8ef89 100644
--- a/pkgs/development/libraries/gnu-efi/default.nix
+++ b/pkgs/development/libraries/gnu-efi/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, fetchFromGitHub, pciutils
+{ lib, stdenv, buildPackages, fetchFromGitHub, fetchpatch, pciutils
 , gitUpdater, fwupd-efi, ipxe, refind, syslinux }:
 
 stdenv.mkDerivation rec {
@@ -12,6 +12,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-xtiKglLXm9m4li/8tqbOsyM6ThwGhyu/g4kw5sC4URY=";
   };
 
+  patches = [
+    # Backport patch fixing memory corruption in rEFInd
+    (fetchpatch {
+      url = "https://github.com/ncroxon/gnu-efi/commit/f5bb548df572c992fe3389a586bec3a19b092c18.diff";
+      hash = "sha256-lImlcFUWKwm3u5srFkZa0QOQzUcpNfqPXOpVlh7d390=";
+    })
+    (fetchpatch {
+      url = "https://github.com/ncroxon/gnu-efi/commit/6b9dae0bef0fab82230a6672eaadd38d739e3e1e.diff";
+      hash = "sha256-1CRD8EY/RGdi7zEQ8NZ+OjA74xZrvNnAkUG8JkJ8/Y4=";
+    })
+  ];
+
   buildInputs = [ pciutils ];
 
   hardeningDisable = [ "stackprotector" ];
