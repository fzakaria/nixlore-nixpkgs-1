From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.bindings-GLFW: drop reference to `darwin.CF` stub
Date: Mon, 21 Apr 2025 21:28:38 +0000
Message-ID: <400646.patch.6c5166e4579a@nixpkgs.nixlore.dev>
In-Reply-To: <400646@nixpkgs.nixlore.dev>
References: <400646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400646/commits/6c5166e4579a33441cff92d8c6db85663cb153c4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 8df220c9beb9..560ce39a869d 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -152,9 +152,6 @@ self: super:
     }) super.OpenGLRaw;
     bindings-GLFW = overrideCabal (drv: {
       librarySystemDepends = [ ];
-      libraryHaskellDepends = drv.libraryHaskellDepends ++ [
-        darwin.CF
-      ];
     }) super.bindings-GLFW;
 
     # cabal2nix likes to generate dependencies on hinotify when hfsevents is
