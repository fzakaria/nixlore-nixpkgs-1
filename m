From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez-racket: Fix build failure
Date: Thu, 26 Sep 2024 20:28:02 +0000
Message-ID: <344725.patch.c65e60fd2108@nixpkgs.nixlore.dev>
In-Reply-To: <344725@nixpkgs.nixlore.dev>
References: <344725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344725/commits/c65e60fd2108e2b79a3b835ed9bbdb5293c4fca0
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chez-racket/shared.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chez-racket/shared.nix b/pkgs/development/compilers/chez-racket/shared.nix
index e9a9e42346d6..71bb710d2048 100644
--- a/pkgs/development/compilers/chez-racket/shared.nix
+++ b/pkgs/development/compilers/chez-racket/shared.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (args // {
 
   postPatch = ''
     export ZLIB="$(find ${zlib.out}/lib -type f | sort | head -n1)"
-    export LZ4="$(find ${lz4.out}/lib -type f | sort | head -n1)"
+    export LZ4="$(find ${lz4.lib}/lib -type f | sort | head -n1)"
   '';
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin ([ cctools darwin.autoSignDarwinBinariesHook ]);
