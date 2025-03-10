From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petsc: make version and source overridable
Date: Mon, 10 Mar 2025 15:08:19 +0000
Message-ID: <388715.patch.a378f9f23585@nixpkgs.nixlore.dev>
In-Reply-To: <388715@nixpkgs.nixlore.dev>
References: <388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388715/commits/a378f9f235853e5b8bf647ebb6bf62514982d1c9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 7ef8de6b4674..d6873811b403 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -2,6 +2,11 @@
   lib,
   stdenv,
   fetchzip,
+  version ? "3.22.4",
+  source ? fetchzip {
+    url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
+    hash = "sha256-8WV1ylXytkhiNa7YpWSOIpSvzLCCjdVVe5SiGfhicas=";
+  },
   cctools,
   gfortran,
   replaceVars,
@@ -53,12 +58,9 @@ assert withMumps -> withScalapack;
 
 stdenv.mkDerivation rec {
   pname = "petsc";
-  version = "3.22.4";
+  inherit version;
 
-  src = fetchzip {
-    url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
-    hash = "sha256-8WV1ylXytkhiNa7YpWSOIpSvzLCCjdVVe5SiGfhicas=";
-  };
+  src = source;
 
   strictDeps = true;
 
