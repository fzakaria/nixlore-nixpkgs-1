From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] crosstest.sh: drop
Date: Thu, 13 Jun 2024 17:37:51 +0000
Message-ID: <319618.patch.50873c5f8271@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/50873c5f82716a29feeb1997c81034a8fb4028cd
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 crosstest.sh | 8 --------
 1 file changed, 8 deletions(-)
 delete mode 100755 crosstest.sh

diff --git a/crosstest.sh b/crosstest.sh
deleted file mode 100755
index b0caf1749969..000000000000
--- a/crosstest.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash
-set -eux
-
-nix-build -A "librandombytes"
-nix-build -I nixpkgs=$PWD -E 'with import <nixpkgs> {}; librandombytes.override({stdenv = clangStdenv;})'
-nix-build -A "pkgsCross.aarch64-multiplatform.librandombytes"
-nix-build -I nixpkgs=$PWD -E 'with import <nixpkgs> {}; pkgsCross.aarch64-multiplatform.librandombytes.override({stdenv = clangStdenv;})'
