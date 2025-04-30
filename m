From: "JJ Brown" <jj.brown@oracle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Using newer version of node for base16-builder
Date: Wed, 30 Apr 2025 20:59:25 +0000
Message-ID: <403154.patch.c4e684845314@nixpkgs.nixlore.dev>
In-Reply-To: <403154@nixpkgs.nixlore.dev>
References: <403154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403154/commits/c4e68484531473ecc1f518404445c66ea49ecf2c
X-GitHub-Login: JJatOracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/base16-builder/generate.sh       | 2 +-
 pkgs/misc/base16-builder/node-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/base16-builder/generate.sh b/pkgs/misc/base16-builder/generate.sh
index af6e7ee4e1f7..d12da7f96f4c 100755
--- a/pkgs/misc/base16-builder/generate.sh
+++ b/pkgs/misc/base16-builder/generate.sh
@@ -1,6 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p nodePackages.node2nix
-exec node2nix --nodejs-18 \
+exec node2nix --pkg-name nodejs_22 \
      --input node-packages.json \
      --output node-packages-generated.nix \
      --composition node-packages.nix \
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
index f4120816cba9..13c6a9d33bb7 100644
--- a/pkgs/misc/base16-builder/node-packages.nix
+++ b/pkgs/misc/base16-builder/node-packages.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_18"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_22"}:
 
 let
   nodeEnv = import ../../development/node-packages/node-env.nix {
