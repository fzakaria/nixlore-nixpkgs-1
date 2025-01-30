From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc9121.doctest: use patch for 9.12 support
Date: Thu, 30 Jan 2025 15:09:08 +0000
Message-ID: <378005.patch.9505a8b672b5@nixpkgs.nixlore.dev>
In-Reply-To: <378005@nixpkgs.nixlore.dev>
References: <378005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378005/commits/9505a8b672b579f79cd553c7793f91a601b91943
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.12.x.nix               | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 63bc19482a64..99c692d3d697 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -58,18 +58,14 @@ self: super: {
   xhtml = null;
 
   doctest = lib.pipe self.doctest_0_23_0 [
-    (lib.warnIf (lib.versionAtLeast super.doctest.version "0.23.0.1")
-      "version override for haskell.packages.ghc912.doctest may no longer be needed"
-      (overrideSrc {
-        # Not yet on hackage: https://github.com/sol/doctest/pull/462
-        src = pkgs.fetchFromGitHub {
-          owner = "sol";
-          repo = "doctest";
-          rev = "77373c5d84cd5e59ea86ec30b9ada874f50fad9e";
-          hash = "sha256-nPfVDnHlKL2DYo9+IDKxA2AvRnjLQ8kr8YGHHD9APvM=";
-        };
+    (appendPatches [
+      (pkgs.fetchpatch {
+        name = "doctest-0.23.0-ghc-9.12.patch";
+        url = "https://github.com/sol/doctest/commit/77373c5d84cd5e59ea86ec30b9ada874f50fad9e.patch";
+        sha256 = "07dx99lna17fni1ccbklijx1ckkf2p4kk9wvkwib0ihmra70zpn2";
+        includes = [ "test/**" ];
       })
-    )
+    ])
     (overrideCabal (drv: {
       testFlags = drv.testFlags or [ ] ++ [
         # These tests require cabal-install
