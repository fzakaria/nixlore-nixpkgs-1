From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] haskellPackages.gogol: remove source override
Date: Sun, 01 Jun 2025 21:38:15 +0000
Message-ID: <413046.patch.1ffb8b4af1f2@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/1ffb8b4af1f21fa56633e737d194efb10c7e59aa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.0.0 has now been released on hackage.
---
 .../haskell-modules/configuration-common.nix  | 39 -------------------
 1 file changed, 39 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cefe96b3258a..b62122a4c420 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3291,45 +3291,6 @@ self: super:
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
-# Gogol Packages
-# 2024-12-27: use latest source files from github, as the hackage release is outdated
-// (
-  let
-    gogolSrc = pkgs.fetchFromGitHub {
-      owner = "brendanhay";
-      repo = "gogol";
-      rev = "a9d50bbd73d2cb9675bd9bff0f50fcd108f95608";
-      sha256 = "sha256-8ilQe/Z5MLFIDY8T68azFpYW5KkSyhy3c6pgWtsje9w=";
-    };
-    setGogolSourceRoot =
-      dir: drv:
-      (overrideCabal (drv: { src = gogolSrc; }) drv).overrideAttrs (_oldAttrs: {
-        sourceRoot = "${gogolSrc.name}/${dir}";
-      });
-    isGogolService = name: lib.hasPrefix "gogol-" name && name != "gogol-core";
-    gogolServices = lib.filter isGogolService (lib.attrNames super);
-    gogolServiceOverrides = (
-      lib.genAttrs gogolServices (name: setGogolSourceRoot "lib/services/${name}" super.${name})
-    );
-  in
-  {
-    gogol-core =
-      assert super.gogol-core.version == "0.5.0";
-      lib.pipe super.gogol-core [
-        (setGogolSourceRoot "lib/gogol-core")
-        (addBuildDepend self.base64)
-        (overrideCabal (drv: {
-          editedCabalFile = null;
-          revision = null;
-        }))
-      ];
-    gogol =
-      assert super.gogol.version == "0.5.0";
-      setGogolSourceRoot "lib/gogol" super.gogol;
-  }
-  // gogolServiceOverrides
-)
-
 # Amazonka Packages
 # 2025-01-24: use latest source files from github, as the hackage release is outdated, https://github.com/brendanhay/amazonka/issues/1001
 // (
