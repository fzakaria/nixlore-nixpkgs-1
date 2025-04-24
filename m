From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] haskell.packages.ghc96.ghc-tags: match ghc-lib (!) version (9.8)
Date: Thu, 24 Apr 2025 19:01:25 +0000
Message-ID: <401526.patch.db84ac048801@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/db84ac048801d571fb67c6983040f3c15d170191
X-GitHub-Login: vcunat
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
