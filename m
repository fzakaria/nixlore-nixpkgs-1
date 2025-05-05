From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/54] haskellPackages.jsonpatch: remove override
Date: Mon, 05 May 2025 12:40:39 +0000
Message-ID: <404362.patch.cb084dff5943@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/cb084dff5943840e23d276ff0848533858629339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 49e21b9e024d..819fdc3346e4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1226,17 +1226,6 @@ self: super:
   # test suite requires git and does a bunch of git operations
   restless-git = dontCheck super.restless-git;
 
-  # Missing test files
-  # https://github.com/pbrisbin/jsonpatch/issues/10
-  jsonpatch = overrideCabal (drv: {
-    testTargets =
-      lib.warnIf (lib.versionAtLeast drv.version "0.3.0.2")
-        "haskellPackages.jsonpatch: override can be dropped"
-        [
-          "readme" # disabled: "spec"
-        ];
-  }) super.jsonpatch;
-
   # Work around https://github.com/haskell/c2hs/issues/192.
   c2hs = dontCheck super.c2hs;
 
