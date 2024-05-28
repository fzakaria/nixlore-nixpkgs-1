From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabal-install: Fix for justStaticExecutables
Date: Tue, 28 May 2024 23:32:48 +0000
Message-ID: <315460.patch.2eef4baff557@nixpkgs.nixlore.dev>
In-Reply-To: <315460@nixpkgs.nixlore.dev>
References: <315460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315460/commits/2eef4baff55758c3b1165a3543a66e8fb1767df1
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `cabal-install` to remove references to GHC, mostly through other
libraries that are included in the binary.

See: #304352
---
 .../haskell-modules/configuration-common.nix        | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 552e5309cdb6..d58e826d5de3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -56,7 +56,18 @@ self: super: {
         };
     in
     {
-      cabal-install = super.cabal-install.overrideScope cabalInstallOverlay;
+      cabal-install =
+        let cabal-install = super.cabal-install.overrideScope cabalInstallOverlay;
+            scope = cabal-install.scope;
+        in overrideCabal (old: {
+            postInstall = ''
+              ${old.postInstall or ""}
+              remove-references-to -t ${scope.ghc} "$out/bin/.cabal-wrapped"
+              remove-references-to -t ${scope.HTTP} "$out/bin/.cabal-wrapped"
+              remove-references-to -t ${scope.Cabal} "$out/bin/.cabal-wrapped"
+            '';
+          }) cabal-install;
+
       cabal-install-solver = super.cabal-install-solver.overrideScope cabalInstallOverlay;
 
       # Needs cabal-install >= 3.8 /as well as/ matching Cabal
