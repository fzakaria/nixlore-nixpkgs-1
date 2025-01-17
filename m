From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.reflex-dom-core: workaround TH bug in JS backend
Date: Fri, 17 Jan 2025 04:24:28 +0000
Message-ID: <374457.patch.e98bb9f7406c@nixpkgs.nixlore.dev>
In-Reply-To: <374457@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457/commits/e98bb9f7406cbe88daf8c899301b6edc06618ef0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 3cd330584f7c..f4f88d4a4e51 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -25,6 +25,7 @@ with haskellLib;
 
   # https://gitlab.haskell.org/ghc/ghc/-/issues/25083#note_578275
   patch = haskellLib.disableParallelBuilding super.patch;
+  reflex-dom-core = haskellLib.disableParallelBuilding super.reflex-dom-core;
 
   reflex-dom = super.reflex-dom.override (drv: {
     jsaddle-webkit2gtk = null;
