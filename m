From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mlton: fix and enable strictDeps
Date: Fri, 06 Dec 2024 13:28:42 +0000
Message-ID: <362408.patch.83adfcfcd256@nixpkgs.nixlore.dev>
In-Reply-To: <362408@nixpkgs.nixlore.dev>
References: <362408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362408/commits/83adfcfcd2568000f6111f5d150b861c6ad2cc76
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/from-git-source.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
index 2a8d13722b86..922ff25c77a2 100644
--- a/pkgs/development/compilers/mlton/from-git-source.nix
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -18,13 +18,15 @@ stdenv.mkDerivation {
     inherit url rev sha256;
   };
 
-  nativeBuildInputs = [ which ];
-
-  buildInputs = [
+  nativeBuildInputs = [
+    which
     mltonBootstrap
-    gmp
   ];
 
+  buildInputs = [ gmp ];
+
+  strictDeps = true;
+
   # build fails otherwise
   enableParallelBuilding = false;
 
