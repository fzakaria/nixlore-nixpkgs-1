From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/72] freebsd.libncurses: Fix typo
Date: Sun, 17 Mar 2024 07:49:09 +0000
Message-ID: <296581.patch.9da429394f81@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/9da429394f81056e5cae74d1f6e1d8d180cdce7a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
index a587b7f23f77..2d6141319ea4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
@@ -1,12 +1,12 @@
-{ lib, versionInfo, mkDerivation, libncurses-tinfo, ...}:
+{ lib, versionData, mkDerivation, libncurses-tinfo, ...}:
 mkDerivation {
   path = "lib/ncurses/ncurses";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
   MK_TESTS = "no";
-  preBuild = lib.optionalString (versionInfo.major == 14) ''
+  preBuild = lib.optionalString (versionData.major == 14) ''
     make -C ../tinfo $makeFlags curses.h ncurses_dll.h ncurses_def.h
   '';
-  buildInputs = lib.optionals (versionInfo.major == 14) [libncurses-tinfo];
+  buildInputs = lib.optionals (versionData.major == 14) [libncurses-tinfo];
 
   # some packages depend on libncursesw.so.8
   postInstall = ''
