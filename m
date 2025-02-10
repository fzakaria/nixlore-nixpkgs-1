From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghcjs810: set up EM_CACHE for emcc
Date: Mon, 10 Feb 2025 23:42:25 +0000
Message-ID: <381024.patch.ca5528aa82a3@nixpkgs.nixlore.dev>
In-Reply-To: <381024@nixpkgs.nixlore.dev>
References: <381024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381024/commits/ca5528aa82a34df65689178ba3cc191a5e51681a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiler function test now causes emcc to try and lock its
cache (which is located in the nix store unless we set EM_CACHE).

Resolves #376582.
---
 pkgs/development/compilers/ghcjs/8.10/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ghcjs/8.10/default.nix b/pkgs/development/compilers/ghcjs/8.10/default.nix
index d3f74f52e86e..c46a84e87791 100644
--- a/pkgs/development/compilers/ghcjs/8.10/default.nix
+++ b/pkgs/development/compilers/ghcjs/8.10/default.nix
@@ -105,6 +105,9 @@ stdenv.mkDerivation {
     touch $HOME/.cabal/config
     cd lib/boot
 
+    export EM_CACHE="$HOME/.emscriptencache"
+    mkdir -p "$EM_CACHE"
+
     mkdir -p $out/bin
     mkdir -p $out/lib/${bootGhcjs.name}
     lndir ${bootGhcjs}/bin $out/bin
