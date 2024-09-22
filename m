From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.brisk-reconciler: remove `with lib;`
Date: Sun, 22 Sep 2024 08:39:24 +0000
Message-ID: <343671.patch.cafa67f0665e@nixpkgs.nixlore.dev>
In-Reply-To: <343671@nixpkgs.nixlore.dev>
References: <343671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343671/commits/cafa67f0665e579cf34aa251f82dc135a25f31b0
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/brisk-reconciler/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/brisk-reconciler/default.nix b/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
index e0057f07464e..addaedd5acae 100644
--- a/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
+++ b/pkgs/development/ocaml-modules/brisk-reconciler/default.nix
@@ -19,7 +19,7 @@ buildDunePackage rec {
     ppxlib
   ];
 
-  meta = with lib; {
+  meta = {
     description = "React.js-like reconciler implemented in OCaml/Reason";
     longDescription = ''
       Easily model any `tree-shaped state` with simple `stateful functions`.
@@ -29,7 +29,7 @@ buildDunePackage rec {
       * stateful functions: Functions that maintain state over time. Imagine that you can take any variable in your function and manage its value over the function's invocation. Now, imagine that any function invocation really creates its own "instance" of the function which will track this state separately from other invocations of this function.
     '';
     homepage = "https://github.com/briskml/brisk-reconciler";
-    maintainers = [ ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+    license = lib.licenses.mit;
   };
 }
