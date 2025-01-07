From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdb: fix -Werror messages
Date: Tue, 07 Jan 2025 18:14:44 +0000
Message-ID: <371873.patch.abbe2cee0dc4@nixpkgs.nixlore.dev>
In-Reply-To: <371873@nixpkgs.nixlore.dev>
References: <371873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371873/commits/abbe2cee0dc41f7c731c8d862ca41b60b6a9484b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who enabled -Werror? I want to do bad things to them!!
---
 pkgs/development/tools/database/cdb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/database/cdb/default.nix b/pkgs/development/tools/database/cdb/default.nix
index 3da8c8855bc3..50dfb0a89b2c 100644
--- a/pkgs/development/tools/database/cdb/default.nix
+++ b/pkgs/development/tools/database/cdb/default.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation {
     "out"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=implicit-int"
+      "-Wno-error=implicit-function-declaration"
+  ];
+
   postPatch = ''
     # A little patch, borrowed from Archlinux AUR, borrowed from Gentoo Portage
     sed -e 's/^extern int errno;$/#include <errno.h>/' -i error.h
