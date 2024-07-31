From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/72] haskellPackages: fix formatting
Date: Wed, 31 Jul 2024 21:22:43 +0000
Message-ID: <331380.patch.7ab199ac2b39@nixpkgs.nixlore.dev>
In-Reply-To: <331380@nixpkgs.nixlore.dev>
References: <331380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331380/commits/7ab199ac2b39ea84a8632c9330219ec55cbdd7fd
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-9.x.nix   | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 5af8de96a4e7..77ce56a9124c 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -3,7 +3,9 @@
 with haskellLib;
 
 let
-  disableParallelBuilding = overrideCabal (drv: { enableParallelBuilding = false; });
+  disableParallelBuilding = overrideCabal (drv: {
+    enableParallelBuilding = false;
+  });
 in
 
 # cabal2nix doesn't properly add dependencies conditional on arch(javascript)
@@ -28,8 +30,11 @@ in
   reflex-dom = super.reflex-dom.override (drv: {
     jsaddle-webkit2gtk = null;
   });
-  patch = pkgs.lib.pipe super.patch (with haskellLib; [
-    disableParallelBuilding # https://gitlab.haskell.org/ghc/ghc/-/issues/25083#note_578275
-    doJailbreak
-  ]);
+  patch = pkgs.lib.pipe super.patch (
+    with haskellLib;
+    [
+      disableParallelBuilding # https://gitlab.haskell.org/ghc/ghc/-/issues/25083#note_578275
+      doJailbreak
+    ]
+  );
 })
