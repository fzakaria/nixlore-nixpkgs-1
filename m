From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.gpu-vulkan-middle: 0.1.0.75 -> 0.1.0.76
Date: Tue, 01 Jul 2025 09:46:00 +0000
Message-ID: <421444.patch.de746fbecefc@nixpkgs.nixlore.dev>
In-Reply-To: <421444@nixpkgs.nixlore.dev>
References: <421444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421444/commits/de746fbecefc41d1b1127e8daef7e66cff321c36
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build of this package after https://github.com/NixOS/nixpkgs/pull/404696.
---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32d2d15f437a..aec8baf24c44 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1315,6 +1315,21 @@ self: super:
   VulkanMemoryAllocator = addExtraLibrary pkgs.vulkan-headers super.VulkanMemoryAllocator;
   vulkan-utils = addExtraLibrary pkgs.vulkan-headers super.vulkan-utils;
 
+  # Support for vulkan-headers 1.4.313.0
+  # https://github.com/YoshikuniJujo/gpu-vulkan-middle/issues/10
+  gpu-vulkan-middle = overrideCabal (drv: {
+    version =
+      let
+        fixed = "0.1.0.76";
+      in
+      lib.warnIf (lib.versionAtLeast drv.version fixed)
+        "haskellPackages.gpu-vulkan-middle: default version ${drv.version} >= ${fixed}, consider dropping override"
+        fixed;
+    sha256 = "sha256-VQAVo/84qPBFkQSmY3pT4WXOK9zrFMpK7WN9/UdED6E=";
+    revision = null;
+    editedCabalFile = null;
+  }) super.gpu-vulkan-middle;
+
   # Generate cli completions for dhall.
   dhall = self.generateOptparseApplicativeCompletions [ "dhall" ] super.dhall;
   # 2025-01-27: allow aeson >= 2.2, 9.8 versions of text and bytestring
