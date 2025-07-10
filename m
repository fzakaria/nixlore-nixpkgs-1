From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/87] haskellPackages.gpu-vulkan-middle: drop obsolete override
Date: Thu, 10 Jul 2025 21:34:24 +0000
Message-ID: <424162.patch.4b59ccb4263a@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/4b59ccb4263a3d0be7312938b682f3239b339e9d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 51093e745d91..20d3d3cc0d40 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1377,21 +1377,6 @@ with haskellLib;
   VulkanMemoryAllocator = addExtraLibrary pkgs.vulkan-headers super.VulkanMemoryAllocator;
   vulkan-utils = addExtraLibrary pkgs.vulkan-headers super.vulkan-utils;
 
-  # Support for vulkan-headers 1.4.313.0
-  # https://github.com/YoshikuniJujo/gpu-vulkan-middle/issues/10
-  gpu-vulkan-middle = overrideCabal (drv: {
-    version =
-      let
-        fixed = "0.1.0.76";
-      in
-      lib.warnIf (lib.versionAtLeast drv.version fixed)
-        "haskellPackages.gpu-vulkan-middle: default version ${drv.version} >= ${fixed}, consider dropping override"
-        fixed;
-    sha256 = "sha256-VQAVo/84qPBFkQSmY3pT4WXOK9zrFMpK7WN9/UdED6E=";
-    revision = null;
-    editedCabalFile = null;
-  }) super.gpu-vulkan-middle;
-
   # Generate cli completions for dhall.
   dhall = self.generateOptparseApplicativeCompletions [ "dhall" ] super.dhall;
   # 2025-01-27: allow aeson >= 2.2, 9.8 versions of text and bytestring
