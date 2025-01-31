From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/geth: remove obsolete networks
Date: Fri, 31 Jan 2025 15:52:41 +0000
Message-ID: <378301.patch.de9134175539@nixpkgs.nixlore.dev>
In-Reply-To: <378301@nixpkgs.nixlore.dev>
References: <378301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378301/commits/de9134175539a2bc14b25c6834aa4d7e692f4144
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These networks are not available anymore as flags, so allowing them would break the module at runtime.
---
 nixos/modules/services/blockchain/ethereum/geth.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index 807d50f8aa7e..570c556ef849 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -126,12 +126,8 @@ let
         network = lib.mkOption {
           type = lib.types.nullOr (
             lib.types.enum [
-              "goerli"
               "holesky"
-              "rinkeby"
-              "ropsten"
               "sepolia"
-              "yolov2"
             ]
           );
           default = null;
