From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: fix build on aarch64-linux and x86_64-linux
Date: Thu, 01 May 2025 16:33:44 +0000
Message-ID: <403353.patch.76729e88f417@nixpkgs.nixlore.dev>
In-Reply-To: <403353@nixpkgs.nixlore.dev>
References: <403353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403353/commits/76729e88f41749cbf5936e9f0d7b1d5e69451ea0
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused dependency on lesstif, which does not build on *-linux.

ZHF: #403336
---
 pkgs/by-name/gi/gildas/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index 6370487384b4..0ef43a03405f 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   python3,
   gfortran,
-  lesstif,
   cfitsio,
   getopt,
   perl,
@@ -52,7 +51,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       gtk2-x11
-      lesstif
       cfitsio
       python3Env
       ncurses
