From: "Akshay Mankar" <itsakshaymankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.amazonka-s3-streaming: Use source from hackage
Date: Tue, 20 May 2025 15:18:32 +0000
Message-ID: <409098.patch.e7c2e6894a8e@nixpkgs.nixlore.dev>
In-Reply-To: <409098@nixpkgs.nixlore.dev>
References: <409098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409098/commits/e7c2e6894a8e885b553020c40ce7426dacf772ba
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is not part of the amazonka repository.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d99970e5d8ad..0616d9f692c4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3292,7 +3292,8 @@ self: super:
         src = amazonkaSrc + "/${dir}";
       })
         drv;
-    isAmazonkaService = name: lib.hasPrefix "amazonka-" name && name != "amazonka-test";
+    isAmazonkaService =
+      name: lib.hasPrefix "amazonka-" name && name != "amazonka-test" && name != "amazonka-s3-streaming";
     amazonkaServices = lib.filter isAmazonkaService (lib.attrNames super);
     amazonkaServiceOverrides = (
       lib.genAttrs amazonkaServices (
