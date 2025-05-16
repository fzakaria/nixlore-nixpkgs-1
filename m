From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.postgres-websockets: fix at run-time
Date: Fri, 16 May 2025 19:10:03 +0000
Message-ID: <407709.patch.1682a0cf73a0@nixpkgs.nixlore.dev>
In-Reply-To: <407709@nixpkgs.nixlore.dev>
References: <407709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407709/commits/1682a0cf73a0c1e1038578f2994e22e4c58cac51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for the failure is still unclear and it was not possible to
reproduce outside nixpkgs, yet.

https://github.com/diogob/postgres-websockets/pull/101#issuecomment-2881016449
(cherry picked from commit 4e216d5059aa8281647391da9953c7f8fa486729)
---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d99970e5d8ad..71d4d6db916e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2712,6 +2712,20 @@ self: super:
   tasty-autocollect = dontCheck super.tasty-autocollect;
 
   postgres-websockets = lib.pipe super.postgres-websockets [
+    (appendPatches [
+      (pkgs.fetchpatch {
+        # Needed for the patch below to apply.
+        name = "remove-protolude.patch";
+        url = "https://github.com/diogob/postgres-websockets/commit/8027c0f6dc0c5fe6bab4e3e7730db8653b2c51cc.patch";
+        hash = "sha256-gefVUR+tJLrmpwnc1hf4GjLbGVe1GwNmLn5YU7qW/HY=";
+      })
+      (pkgs.fetchpatch {
+        # Can be removed with the next update.
+        name = "fix-connection-closing-when-no-write-mode-is-present.patch";
+        url = "https://github.com/diogob/postgres-websockets/commit/577a2f0bf4750c682c2c3c63e37d90e0ec6f95eb.patch";
+        hash = "sha256-7PCVbfNiJhWfmQrEjaVqbmCL5jffhofOto1RF2FVYJo=";
+      })
+    ])
     (addTestToolDepends [
       pkgs.postgresql
       pkgs.postgresqlTestHook
