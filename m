From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bochs: yet another workaround for Darwin
Date: Sat, 27 Apr 2024 17:49:27 +0000
Message-ID: <307276.patch.91c8f450d7cd@nixpkgs.nixlore.dev>
In-Reply-To: <307276@nixpkgs.nixlore.dev>
References: <307276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307276/commits/91c8f450d7cd0e8f9fd84996ad7724319bfcc232
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bochs/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index 4baf636b8823..69a66b94de3e 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -139,7 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature (!stdenv.isDarwin) "sb16")
   ];
 
-  outputs = [ "out" "lib" "doc" "man" ];
+  # No lib output or else Darwin cries
+  outputs = [ "out" "doc" "man" ];
 
   enableParallelBuilding = true;
 
