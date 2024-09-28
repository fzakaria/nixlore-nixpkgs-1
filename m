From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrtools: remove -fpermissive due to revert of gcc_14 as default
Date: Sat, 28 Sep 2024 16:25:48 +0000
Message-ID: <345132.patch.76aeca8297c1@nixpkgs.nixlore.dev>
In-Reply-To: <345132@nixpkgs.nixlore.dev>
References: <345132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345132/commits/76aeca8297c18213c7eab8ab721c38d6de77d576
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build with gcc_13 as default, opting to remove the flag
for the time being instead of conditioning to the gcc version

Not showing up on hydra at the moment
---
 pkgs/tools/cd-dvd/cdrtools/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
index 7b8e1c4d1c81..d264a0f8bdb3 100644
--- a/pkgs/tools/cd-dvd/cdrtools/default.nix
+++ b/pkgs/tools/cd-dvd/cdrtools/default.nix
@@ -27,10 +27,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "GMAKE_NOWARN=true" "INS_BASE=/" "INS_RBASE=/" "DESTDIR=${placeholder "out"}" ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-fpermissive";
-  };
-
   enableParallelBuilding = false; # parallel building fails on some linux machines
 
   hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
