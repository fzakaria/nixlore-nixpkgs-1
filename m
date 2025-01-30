From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] haskell: access haskell.lib via pkgs.haskell fixpoint
Date: Thu, 30 Jan 2025 17:06:06 +0000
Message-ID: <378063.patch.6a69ae34f810@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/6a69ae34f810d4818bee6cf735bc7e9bff6c1c32
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index bf1cd6aa1885..6c3d7f54f666 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -30,13 +30,8 @@ let
     "ghcjs810"
   ];
 
-  haskellLibUncomposable = import ../development/haskell-modules/lib {
-    inherit (pkgs) lib;
-    inherit pkgs;
-  };
-
   callPackage = newScope {
-    haskellLib = haskellLibUncomposable.compose;
+    haskellLib = pkgs.haskell.lib.compose;
     overrides = pkgs.haskell.packageOverrides;
   };
 
@@ -61,7 +56,10 @@ let
 
 in
 {
-  lib = haskellLibUncomposable;
+  lib = import ../development/haskell-modules/lib {
+    inherit (pkgs) lib;
+    inherit pkgs;
+  };
 
   package-list = callPackage ../development/haskell-modules/package-list.nix { };
 
