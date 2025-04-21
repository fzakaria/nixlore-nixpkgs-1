From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc96.ghc-tags: match ghc-lib (!) version (9.8)
Date: Mon, 21 Apr 2025 23:51:28 +0000
Message-ID: <400694.patch.8c3965d6ab43@nixpkgs.nixlore.dev>
In-Reply-To: <400694@nixpkgs.nixlore.dev>
References: <400694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400694/commits/8c3965d6ab4307e8210f3be3d0b3d8a9580ebc11
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 5b1eb7ea7dd6..ded331ba9337 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -84,7 +84,8 @@ self: super:
   th-extras = doJailbreak super.th-extras;
 
   # not in Stackage, needs to match ghc-lib
-  ghc-tags = doDistribute self.ghc-tags_1_7;
+  # since expression is generated for 9.8, ghc-lib dep needs to be added manually
+  ghc-tags = doDistribute (addBuildDepends [ self.ghc-lib ] self.ghc-tags_1_8);
 
   #
   # Too strict bounds without upstream fix
