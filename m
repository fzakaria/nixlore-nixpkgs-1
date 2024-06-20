From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tests.haskell.cabalSdist.localFromCabalSdist: prevent unnecessary rebuilds"
Date: Thu, 20 Jun 2024 12:19:49 +0000
Message-ID: <321246.patch.d77ed98559e1@nixpkgs.nixlore.dev>
In-Reply-To: <321246@nixpkgs.nixlore.dev>
References: <321246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321246/commits/d77ed98559e1e942692183dde6cb3e0833682f54
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 81c06bc6094a3a637c90e1ad57616caf2f137a07.

Reason for revert: This change breaks the
`tests.haskell.cabalSdist.assumptionLocalHasDirectReference` test which
relies on checking for the test source store path in the resulting
derivation files. 81c06bc6094a3a637c90e1ad57616caf2f137a07 did not
account for this in the change (though it should be possible).
---
 pkgs/test/haskell/cabalSdist/local/generated.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/test/haskell/cabalSdist/local/generated.nix b/pkgs/test/haskell/cabalSdist/local/generated.nix
index f6463e762ddd..bfa299962bcb 100644
--- a/pkgs/test/haskell/cabalSdist/local/generated.nix
+++ b/pkgs/test/haskell/cabalSdist/local/generated.nix
@@ -3,14 +3,7 @@
 mkDerivation {
   pname = "local";
   version = "0.1.0.0";
-  src = lib.fileset.toSource {
-    root = ./.;
-    fileset = lib.fileset.unions [
-      ./app
-      ./CHANGELOG.md
-      ./local.cabal
-    ];
-  };
+  src = ./.;
   isLibrary = false;
   isExecutable = true;
   executableHaskellDepends = [ base ];
