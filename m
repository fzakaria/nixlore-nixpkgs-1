From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv-bootstrap-tools: use bashNonInteractive
Date: Wed, 16 Apr 2025 10:56:57 +0000
Message-ID: <399167.patch.53ede10393cb@nixpkgs.nixlore.dev>
In-Reply-To: <399167@nixpkgs.nixlore.dev>
References: <399167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399167/commits/53ede10393cb7f67214cd41588b0a46eeb5ce28b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently bash is bashInteractive, and it depends on readline. We don't
copy readline so bash from bootstrap-tools is broken.
---
 pkgs/stdenv/linux/stdenv-bootstrap-tools.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
index 14b8eb9581bd..5293240a4480 100644
--- a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  bash,
+  bashNonInteractive,
   binutils,
   bootBinutils,
   bootGCC,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -d ${coreutilsMinimal.out}/bin/* $out/bin
       (cd $out/bin && rm vdir dir sha*sum pinky factor pathchk runcon shuf who whoami shred users)
 
-      cp ${bash.out}/bin/bash $out/bin
+      cp ${bashNonInteractive.out}/bin/bash $out/bin
       cp ${findutils.out}/bin/find $out/bin
       cp ${findutils.out}/bin/xargs $out/bin
       cp -d ${diffutils.out}/bin/* $out/bin
