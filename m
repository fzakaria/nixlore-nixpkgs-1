From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] haskellPackages.reflex-dom: reformat override
Date: Wed, 23 Apr 2025 11:35:59 +0000
Message-ID: <401105.patch.dbb2d5c1fa4e@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105/commits/dbb2d5c1fa4ef1e98e126129376864a7d107e60d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-9.x.nix           | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index a452a6bd1a9c..5634e8bd7e51 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -35,11 +35,9 @@ with haskellLib;
   patch = haskellLib.disableParallelBuilding super.patch;
   reflex-dom-core = haskellLib.disableParallelBuilding super.reflex-dom-core;
 
-  reflex-dom =
-    super.reflex-dom.override
-    (drv: {
-      jsaddle-webkit2gtk = null;
-    });
+  reflex-dom = super.reflex-dom.override (drv: {
+    jsaddle-webkit2gtk = null;
+  });
 
   miso-examples = pkgs.lib.pipe super.miso-examples [
     (addBuildDepends (
