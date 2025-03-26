From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netkittftp: fix compilation
Date: Wed, 26 Mar 2025 23:51:26 +0000
Message-ID: <393549.patch.ead1e597bedf@nixpkgs.nixlore.dev>
In-Reply-To: <393549@nixpkgs.nixlore.dev>
References: <393549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393549/commits/ead1e597bedf1c8d1fde1003f345578b675dfd19
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netkittftp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netkittftp/package.nix b/pkgs/by-name/ne/netkittftp/package.nix
index 077438c0e4e7..08b549b319ff 100644
--- a/pkgs/by-name/ne/netkittftp/package.nix
+++ b/pkgs/by-name/ne/netkittftp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     sha256 = "0kfibbjmy85r3k92cdchha78nzb6silkgn1zaq9g8qaf1l0w0hrs";
   };
 
+  patches = [
+    # fix compilation errors, warning and many style issues
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/n/netkit-tftp/0.17-23/debian/patches/debian_changes_0.17-18.patch";
+      hash = "sha256-kprmSMoNF6E8GGRIPWDLWcqfPRxdUeheeLoFNqI3Uv0=";
+    })
+  ];
+
   preInstall = "
     mkdir -p $out/man/man{1,8} $out/sbin $out/bin
   ";
