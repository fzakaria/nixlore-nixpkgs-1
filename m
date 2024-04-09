From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.ghcjs.ghc: make EM_CACHE absolute
Date: Tue, 09 Apr 2024 17:27:13 +0000
Message-ID: <302887.patch.76ec4a771b1f@nixpkgs.nixlore.dev>
In-Reply-To: <302887@nixpkgs.nixlore.dev>
References: <302887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302887/commits/76ec4a771b1f0ba99195ad386c83171e3a1cdfe6
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emscripten-3.1.51 fails to compile code (with cache locking problems) if
EM_CACHE is relative.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 465db3a25296..b201379668b1 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -350,10 +350,10 @@ stdenv.mkDerivation ({
                     '*-android*|*-gnueabi*|*-musleabi*)'
       done
   ''
-  # Need to make writable EM_CACHE for emscripten
+  # Need to make writable EM_CACHE for emscripten. The path in EM_CACHE must be absolute.
   # https://gitlab.haskell.org/ghc/ghc/-/wikis/javascript-backend#configure-fails-with-sub-word-sized-atomic-operations-not-available
   + lib.optionalString targetPlatform.isGhcjs ''
-    export EM_CACHE="$(mktemp -d emcache.XXXXXXXXXX)"
+    export EM_CACHE="$(realpath $(mktemp -d emcache.XXXXXXXXXX))"
     cp -Lr ${targetCC /* == emscripten */}/share/emscripten/cache/* "$EM_CACHE/"
     chmod u+rwX -R "$EM_CACHE"
   ''
