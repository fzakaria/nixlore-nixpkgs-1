From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] slepc: 3.22.2 -> 3.23.0
Date: Sun, 23 Mar 2025 13:59:57 +0000
Message-ID: <392392.patch.26d320d7a969@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/26d320d7a9695e1af414d1df62569935c03df7ff
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slepc/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 371cd1d15805..42add99600f3 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  sowing,
   python3,
   python3Packages,
   arpack-mpi,
@@ -17,13 +16,13 @@ assert petsc.mpiSupport;
 assert pythonSupport -> petsc.pythonSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "slepc";
-  version = "3.22.2";
+  version = "3.23.0";
 
   src = fetchFromGitLab {
     owner = "slepc";
     repo = "slepc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a5DmsA7NAlhrEaS43TYPk7vtDfhXLEP+5sftu2A9Yt4=";
+    hash = "sha256-Z9CVZQ/Ezb1S2EkTb9amAPxaN4tiUnKrbvQIc3BnVuU=";
   };
 
   postPatch = ''
@@ -33,11 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
       "slepc.prefixdir,'${python3.sitePackages}'"
 
     patchShebangs lib/slepc/bin
-
-    # Use system bfort
-    substituteInPlace config/packages/sowing.py \
-      --replace-fail "bfort = os.path.join(archdir,'bin','bfort')" \
-      "bfort = '${sowing}/bin/bfort'"
   '';
 
   # Usually this project is being built as part of a `petsc` build or as part of
