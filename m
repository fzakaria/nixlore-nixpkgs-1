From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Reject string import definitions in swapDevices
Date: Wed, 30 Oct 2024 01:57:56 +0000
Message-ID: <352252.patch.baf5375c741e@nixpkgs.nixlore.dev>
In-Reply-To: <352252@nixpkgs.nixlore.dev>
References: <352252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352252/commits/baf5375c741e2008a24eeff84b57a2324aaa97b5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a footgun.
---
 nixos/modules/config/swap.nix             | 8 ++++++--
 nixos/modules/tasks/encrypted-devices.nix | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index e945e18b1f25..68ca5d218f42 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -216,8 +216,12 @@ in
         {command}`mkswap -L`).  Using a label is
         recommended.
       '';
-
-      type = types.listOf (types.submodule swapCfg);
+      type =
+        let
+          t = types.submodule swapCfg;
+          disallow = s: throw "Definitions for swapDevices items must be submodules, normally either { device = \"…\"; } or { label = \"…\"; }, but got a definition that is just ${lib.strings.escapeNixString s}";
+        in
+        types.listOf (types.coercedTo types.str disallow t // { inherit (t) description; });
     };
 
   };
diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index 86b1aa7d2ec8..b20198713b2a 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -74,7 +74,7 @@ in
       type = with lib.types; attrsOf (submodule encryptedFSOptions);
     };
     swapDevices = mkOption {
-      type = with lib.types; listOf (submodule encryptedFSOptions);
+      type = with lib.types; listOf (coercedTo str null (submodule encryptedFSOptions));
     };
   };
 
