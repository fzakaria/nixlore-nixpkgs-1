From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs: merge lists inside config
Date: Wed, 25 Dec 2024 02:39:11 +0000
Message-ID: <368051.patch.9f28eb66baaa@nixpkgs.nixlore.dev>
In-Reply-To: <368051@nixpkgs.nixlore.dev>
References: <368051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368051/commits/9f28eb66baaabf64629ab62273cd55140e58c708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eg permittedInsecurePackages
---
 nixos/modules/misc/nixpkgs.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index e1c705eef3b5..37f8d2d5fb17 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -19,7 +19,19 @@ let
       lhs = optCall lhs_ { inherit pkgs; };
       rhs = optCall rhs_ { inherit pkgs; };
     in
-    lib.recursiveUpdate lhs rhs
+    (lib.zipAttrsWith
+      (
+        name: values:
+        let
+          rhs' = lib.elemAt values 0;
+        in
+        if builtins.isList rhs' then lib.concatLists values else rhs'
+      )
+      [
+        lhs
+        rhs
+      ]
+    )
     // lib.optionalAttrs (lhs ? packageOverrides) {
       packageOverrides =
         pkgs:
