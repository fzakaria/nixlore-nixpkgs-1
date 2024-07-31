From: "ymeister" <47071325+ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/72] haskellPackages.patch: fix build on js backend
Date: Wed, 31 Jul 2024 21:21:52 +0000
Message-ID: <331380.patch.f59c64470d80@nixpkgs.nixlore.dev>
In-Reply-To: <331380@nixpkgs.nixlore.dev>
References: <331380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331380/commits/f59c64470d8091b21c0190cfcf9508c5ceda5af1
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-9.x.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 1f5a62549b78..5af8de96a4e7 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -2,6 +2,10 @@
 
 with haskellLib;
 
+let
+  disableParallelBuilding = overrideCabal (drv: { enableParallelBuilding = false; });
+in
+
 # cabal2nix doesn't properly add dependencies conditional on arch(javascript)
 
 (self: super: {
@@ -24,4 +28,8 @@ with haskellLib;
   reflex-dom = super.reflex-dom.override (drv: {
     jsaddle-webkit2gtk = null;
   });
+  patch = pkgs.lib.pipe super.patch (with haskellLib; [
+    disableParallelBuilding # https://gitlab.haskell.org/ghc/ghc/-/issues/25083#note_578275
+    doJailbreak
+  ]);
 })
