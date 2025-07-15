From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cachix: reduce closure from 166M to 153M
Date: Tue, 15 Jul 2025 19:58:19 +0000
Message-ID: <425553.patch.9a9dcb276c18@nixpkgs.nixlore.dev>
In-Reply-To: <425553@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553/commits/9a9dcb276c18cfb5de243833aac7436589f6e177
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9cf00c318a16..617973316544 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -638,10 +638,10 @@ with haskellLib;
       (
         lib.pipe
           (super.cachix.override {
-            nix = self.hercules-ci-cnix-store.nixPackage;
+            nix = self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; };
           })
           [
-            (addBuildTool self.hercules-ci-cnix-store.nixPackage)
+            (addBuildTool self.hercules-ci-cnix-store.nixPackage.override { withAWS = false; })
             (addBuildTool pkgs.buildPackages.pkg-config)
             (addBuildDepend self.hnix-store-nar)
           ]
