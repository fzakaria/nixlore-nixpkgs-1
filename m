From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sourcehut: fix eval
Date: Thu, 30 Nov 2023 01:53:08 +0000
Message-ID: <271083.patch.8c734937d647@nixpkgs.nixlore.dev>
In-Reply-To: <271083@nixpkgs.nixlore.dev>
References: <271083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271083/commits/8c734937d6473d4e707c5c96c36e3d91009d2e3d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index f3cf1a2121a2..aa803d3bb693 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -5,7 +5,7 @@ let
   inherit (lib) generators maintainers types;
   inherit (lib.attrsets) attrValues filterAttrs mapAttrs mapAttrsToList recursiveUpdate;
   inherit (lib.lists) flatten optional optionals;
-  inherit (lib.options) literalExpression mkEnableOption mkOption;
+  inherit (lib.options) literalExpression mkEnableOption mkOption mkPackageOption;
   inherit (lib.strings) concatMapStringsSep concatStringsSep optionalString versionOlder;
   inherit (lib.trivial) mapNullable;
   inherit (lib.modules) mkBefore mkDefault mkForce mkIf mkMerge
