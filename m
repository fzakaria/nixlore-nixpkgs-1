From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bb: fix bulid by setting C std to gnu89
Date: Mon, 13 May 2024 09:32:23 +0000
Message-ID: <311302.patch.c929dae5d710@nixpkgs.nixlore.dev>
In-Reply-To: <311302@nixpkgs.nixlore.dev>
References: <311302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311302/commits/c929dae5d710d2eeec960dbe01b2bc0bd4faa4cb
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
index f142a053b52d..ac78734f1a47 100644
--- a/pkgs/applications/misc/bb/default.nix
+++ b/pkgs/applications/misc/bb/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
     sed -i -e '/^#include <malloc.h>$/d' *.c
   '';
 
+  env.CFLAGS = "-std=gnu89";
   # error: 'regparm' is not valid on this platform
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
     stdenv.isDarwin && stdenv.isAarch64
