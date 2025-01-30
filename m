From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] haskell.compiler.ghcHEAD: match odd version number to even rule
Date: Thu, 30 Jan 2025 17:06:08 +0000
Message-ID: <378063.patch.97a1756be074@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/97a1756be0745e1e07bd4d8077527d5e81f50921
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 53ba2f2fceed..a3f00c95b763 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -247,8 +247,7 @@ let
       # 2024-12-21: Support range >= 13 && < 20
       llvmVersion = 19;
     };
-    # TODO(@sternenseemann): add one to odd minor versions
-    "9.13" = {
+    "9.14" = {
       bootPkgsAttr =
         # No suitable bindist packaged yet
         "ghc9101";
@@ -333,10 +332,15 @@ in
       ghc912 = compiler.ghc9121;
       ghcHEAD =
         let
-          headMajorMinor = "9.13";
-          ghc = makeGhc ../development/compilers/ghc/head.nix ghcRules.${headMajorMinor};
+          major = 9;
+          minor = 13;
+          ghc = makeGhc
+            ../development/compilers/ghc/head.nix
+            # GHC's master branch always has an odd version minor number.
+            # Our rules/configurations use the even version number of the following release.
+            ghcRules."${toString major}.${toString (minor + 1)}";
         in
-        assert lib.hasPrefix headMajorMinor ghc.version;
+        assert lib.hasPrefix "${toString major}.${toString minor}" ghc.version;
         ghc;
     }
     // ghcsByVersion;
