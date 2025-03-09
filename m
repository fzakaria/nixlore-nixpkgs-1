From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcrypt: unbreak on GCC 14
Date: Sun, 09 Mar 2025 22:26:28 +0000
Message-ID: <388546.patch.e42b3fdaa458@nixpkgs.nixlore.dev>
In-Reply-To: <388546@nixpkgs.nixlore.dev>
References: <388546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388546/commits/e42b3fdaa45871ff249e40e459e1fbf9aff1d9c6
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcrypt/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcrypt/package.nix b/pkgs/by-name/mc/mcrypt/package.nix
index 711268aef320..9c742e675f94 100644
--- a/pkgs/by-name/mc/mcrypt/package.nix
+++ b/pkgs/by-name/mc/mcrypt/package.nix
@@ -28,9 +28,7 @@ stdenv.mkDerivation rec {
     libmhash
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
-  };
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
 
   meta = {
     description = "Replacement for old UNIX crypt(1)";
