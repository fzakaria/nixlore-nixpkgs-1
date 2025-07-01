From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.adios2: fix build
Date: Tue, 01 Jul 2025 20:16:01 +0000
Message-ID: <421605.patch.00814c9389cb@nixpkgs.nixlore.dev>
In-Reply-To: <421605@nixpkgs.nixlore.dev>
References: <421605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421605/commits/00814c9389cbd36bcd445bbb9d21a3dfbc77d9e2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catalyst with pythonSupport propagates the python include header to adios2.
This causes a mismatch if Catalyst and adios2 are built with different
Python versions.

Ensure Catalyst uses the same Python package as adios2 to fix the build
when using python312Packages.adios2.
---
 pkgs/by-name/ad/adios2/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 57a752309cea..70a6eaa513aa 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -39,7 +39,12 @@ let
       cppSupport = !mpiSupport;
     };
     catalyst = catalyst.override {
-      inherit mpi mpiSupport pythonSupport;
+      inherit
+        mpi
+        mpiSupport
+        python3Packages
+        pythonSupport
+        ;
     };
     mpi4py = python3Packages.mpi4py.override { inherit mpi; };
   };
