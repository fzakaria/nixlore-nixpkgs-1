From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] petsc: add __darwinAllowLocalNetworking = true to support mpiCheck
Date: Sun, 20 Apr 2025 16:28:28 +0000
Message-ID: <400357.patch.20bb2242ed8c@nixpkgs.nixlore.dev>
In-Reply-To: <400357@nixpkgs.nixlore.dev>
References: <400357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400357/commits/20bb2242ed8c61915b2459cf3e271b7d6e199a91
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 92af728022bd..e05d85d7f2a2 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -237,6 +237,8 @@ stdenv.mkDerivation (finalAttrs: {
     ) finalAttrs.buildInputs
   );
 
+  __darwinAllowLocalNetworking = true;
+
   # This is needed as the checks need to compile and link the test cases with
   # -lpetsc, which is not available in the checkPhase, which is executed before
   # the installPhase. The installCheckPhase comes after the installPhase, so
