From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raze: 1.10.2 -> 1.11.0
Date: Sun, 23 Feb 2025 03:57:44 +0000
Message-ID: <384427.patch.d9d0fa164e04@nixpkgs.nixlore.dev>
In-Reply-To: <384427@nixpkgs.nixlore.dev>
References: <384427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384427/commits/d9d0fa164e0481cece3a0864965ce6971c04d1e0
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raze/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ra/raze/package.nix b/pkgs/by-name/ra/raze/package.nix
index 7c3228700391..ba5c46242ebb 100644
--- a/pkgs/by-name/ra/raze/package.nix
+++ b/pkgs/by-name/ra/raze/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "raze";
-  version = "1.10.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "ZDoom";
     repo = "Raze";
     tag = finalAttrs.version;
-    hash = "sha256-R3Sm/cibg+D2QPS4UisRp91xvz3Ine2BUR8jF5Rbj1g=";
+    hash = "sha256-P8iwCkLch8054PwnGmgqTPWA8O2yyMruDeUDJGxDI2Q=";
     leaveDotGit = true;
     postFetch = ''
       cd $out
@@ -35,15 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patches = [
-    # Fix build with gcc14
-    (fetchpatch {
-      name = "fix-gcc14.patch";
-      url = "https://github.com/ZDoom/Raze/commit/f3cad8426cd808be5ded036ed12a497d27d3742e.patch";
-      hash = "sha256-TMx5gFmcuSQbVPjpBnKgK7EluqPSWhLF+TU8ZRaL7LE=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
