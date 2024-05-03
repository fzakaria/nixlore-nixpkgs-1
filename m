From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/shells-environment: allow lists of paths
Date: Fri, 03 May 2024 11:44:29 +0000
Message-ID: <308779.patch.d917bac7c5e9@nixpkgs.nixlore.dev>
In-Reply-To: <308779@nixpkgs.nixlore.dev>
References: <308779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308779/commits/d917bac7c5e95e7534e258479c2eb79052142985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 49aae5ab438d..50796f8bc6f1 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -42,7 +42,7 @@ in
         strings.  The latter is concatenated, interspersed with colon
         characters.
       '';
-      type = with types; attrsOf (oneOf [ (listOf (oneOf [ int str ])) int str path ]);
+      type = with types; attrsOf (oneOf [ (listOf (oneOf [ int str path ])) int str path ]);
       apply = let
         toStr = v: if isPath v then "${v}" else toString v;
       in mapAttrs (n: v: if isList v then concatMapStringsSep ":" toStr v else toStr v);
