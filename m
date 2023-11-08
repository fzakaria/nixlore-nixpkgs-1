From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib: constrain to non-hosted environments
Date: Wed, 08 Nov 2023 13:23:05 +0000
Message-ID: <266268.patch.165cc5cc3c28@nixpkgs.nixlore.dev>
In-Reply-To: <266268@nixpkgs.nixlore.dev>
References: <266268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266268/commits/165cc5cc3c280a3066df3dc19d9113ba47cc81c0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure was exposed by commit cf1b7c4d5 "newlib: fix build of
nano variant on non-ARM architectures" where an assertion was added when
$out is an empty directory. On x86_64-linux (hosted) `newlib` attribute
failed as: https://hydra.nixos.org/log/nv0q296sc06achvd7ljlrsn8x3qh8fg1-newlib-4.3.0.20230120.drv

Let's mark `newlib` as broken on hosted (non-embedded, no-bare-metal)
targets.

ZHF: https://github.com/NixOS/nixpkgs/issues/265948
---
 pkgs/development/misc/newlib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index d162753608bd..04d8516958fe 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -96,5 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     # COPYING.NEWLIB
     # COPYING3
     license = licenses.gpl2Plus;
+    # newlib frequently does ont supply any files on hosted targets like
+    # x86_64-unknown-linux-gnu: https://hydra.nixos.org/log/nv0q296sc06achvd7ljlrsn8x3qh8fg1-newlib-4.3.0.20230120.drv
+    # Let's constrain `newlib` package to bare-metal alone.
+    broken = !stdenv.hostPlatform.isNone;
   };
 })
