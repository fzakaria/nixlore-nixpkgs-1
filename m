From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] petsc: remove redundant configureScript
Date: Thu, 13 Mar 2025 23:11:55 +0000
Message-ID: <389678.patch.e1b955a3a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <389678@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678/commits/e1b955a3a7a63369acc5be25ba3c63c5205857ed
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shebang in configure script is auto patched
---
 pkgs/by-name/pe/petsc/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 70a0e5e76970..391de457d789 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -164,8 +164,6 @@ stdenv.mkDerivation rec {
     "fortify3"
   ];
 
-  configureScript = "python ./configure";
-
   installTargets = [ (if withExamples then "install" else "install-lib") ];
 
   enableParallelBuilding = true;
