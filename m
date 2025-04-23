From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] haskellPackages.reflex-dom: remove eval warning
Date: Wed, 23 Apr 2025 11:35:53 +0000
Message-ID: <401105.patch.e3e0073548fc@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105/commits/e3e0073548fca0a1adddd634ebddc5305340c4d9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-9.x.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 00700e48e289..a452a6bd1a9c 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -36,11 +36,10 @@ with haskellLib;
   reflex-dom-core = haskellLib.disableParallelBuilding super.reflex-dom-core;
 
   reflex-dom =
-    lib.warn "reflex-dom builds with JS backend but it is missing fixes for working at runtime"
-      super.reflex-dom.override
-      (drv: {
-        jsaddle-webkit2gtk = null;
-      });
+    super.reflex-dom.override
+    (drv: {
+      jsaddle-webkit2gtk = null;
+    });
 
   miso-examples = pkgs.lib.pipe super.miso-examples [
     (addBuildDepends (
