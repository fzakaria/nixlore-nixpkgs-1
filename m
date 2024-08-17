From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: Fix referring to deprecated alias.
Date: Sat, 17 Aug 2024 15:26:46 +0000
Message-ID: <335400.patch.98f654ed611f@nixpkgs.nixlore.dev>
In-Reply-To: <335400@nixpkgs.nixlore.dev>
References: <335400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400/commits/98f654ed611f05d27445a93e0a23a4b256218aad
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to commit

    ae5074ef cudaPackages: fix an annoying warning caused by alias

Can be verified with:

    NIX_ABORT_ON_WARN=true NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-instantiate -A cudaPackages.cudnn
---
 pkgs/development/cuda-modules/generic-builders/multiplex.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index ce50653bb5d4..ef6b11ffb5b6 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -127,6 +127,8 @@ let
             inherit pname;
             redistName = pname;
             inherit (shims) redistribRelease featureRelease;
+            # get `autoAddDriverRunpath` from pkgs instead of cudaPackages' alias to avoid warning
+            inherit (final.callPackage ({ pkgs }: pkgs) { }) autoAddDriverRunpath;
           };
           fixedDrv = drv.overrideAttrs (overrideAttrsFixupFn final package);
         in
