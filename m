From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/lighthouse: use mkPackageOption
Date: Tue, 30 Jan 2024 13:54:41 +0000
Message-ID: <285005.patch.b6a0bf0b6259@nixpkgs.nixlore.dev>
In-Reply-To: <285005@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005/commits/b6a0bf0b6259843f43cd8019546cb0d5e7dfffe2
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 31de6113a5d7..7fa36bc659e8 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -216,12 +216,7 @@ in
         example = "";
       };
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.lighthouse;
-        defaultText = literalExpression "pkgs.lighthouse";
-        description = lib.mdDoc "The lighthouse package that should be used.";
-      };
+      package = lib.mkPackageOption pkgs "lighthouse" { };
     };
   };
 
