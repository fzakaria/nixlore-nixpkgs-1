From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmsh: fix openmp support for Darwin platform
Date: Sun, 13 Apr 2025 06:08:16 +0000
Message-ID: <398286.patch.1a6cc76a4f99@nixpkgs.nixlore.dev>
In-Reply-To: <398286@nixpkgs.nixlore.dev>
References: <398286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398286/commits/1a6cc76a4f9941200664e9668cae5b5132c6d5e2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmsh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index ba3a25c8be7a..dd3d3efd0a31 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGLU,
   xorg,
   opencascade-occt,
+  llvmPackages,
   python ? null,
   enablePython ? false,
 }:
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
       xorg.libSM
       xorg.libICE
     ]
+    ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
     ++ lib.optional enablePython python;
 
   enableParallelBuilding = true;
