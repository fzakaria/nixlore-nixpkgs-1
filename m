From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix error in `overrideScope` signature
Date: Fri, 08 Mar 2024 02:45:49 +0000
Message-ID: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194/commits/7ef63989347023392e7eb797f00c59e4d16aec5e
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cc923e9aaaf6..66638b63342a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -336,7 +336,7 @@ rec {
     scope :: {
       callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
       newScope = AttrSet -> scope
-      overrideScope = (AttrSet -> AttrSet) -> scope
+      overrideScope = (scope -> scope -> AttrSet) -> scope
       packages :: AttrSet -> AttrSet
     }
     ```
@@ -357,10 +357,12 @@ rec {
 
       Takes an attribute set `attrs` and returns a scope that extends the original scope.
 
-    - `overrideScope` (`(AttrSet -> AttrSet) -> scope`)
+    - `overrideScope` (`(scope -> scope -> AttrSet) -> scope`)
 
-      Takes a function `g` like the argument `f` to `makeScope`, and returns a new scope where values returned by the original `f` are overriddne with values returned by `g`.
-      This allows subsequent modification of the final attribute set in a consistent way, i.e. all functions `p` invoked with `callPackage` will be called with the overridden values.
+      Takes a function `g` of the form `final: prev: { # attributes }` to act as an overlay on `f`, and returns a new scope with values determined by `extends g f`.
+      See [](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.fixedPoints.extends) for details.
+
+      This allows subsequent modification of the final attribute set in a consistent way, i.e. all functions `p` invoked with `callPackage` will be called with the modified values.
 
     - `packages` (`AttrSet -> AttrSet`)
 
