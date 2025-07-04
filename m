From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor rev = version to tag = version
Date: Fri, 04 Jul 2025 17:43:32 +0000
Message-ID: <422472.patch.f27a2f65812f@nixpkgs.nixlore.dev>
In-Reply-To: <422472@nixpkgs.nixlore.dev>
References: <422472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422472/commits/f27a2f65812fa67a6372ce4acdc9ca488291c96b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospike/package.nix  |  2 +-
 pkgs/by-name/al/alienarena/package.nix |  2 +-
 pkgs/by-name/am/amd-blis/package.nix   |  2 +-
 pkgs/by-name/an/angsd/package.nix      | 57 --------------------------
 4 files changed, 3 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/an/angsd/package.nix

diff --git a/pkgs/by-name/ae/aerospike/package.nix b/pkgs/by-name/ae/aerospike/package.nix
index b90753491800..b247d85e5615 100644
--- a/pkgs/by-name/ae/aerospike/package.nix
+++ b/pkgs/by-name/ae/aerospike/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "aerospike";
     repo = "aerospike-server";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-RZqlU6vF8w/w8YZRmDV1x/X6tMQ+I1HEwx2WA3zS7mc=";
     fetchSubmodules = true;
   };
diff --git a/pkgs/by-name/al/alienarena/package.nix b/pkgs/by-name/al/alienarena/package.nix
index 7bd034f88a31..0ec560ad6535 100644
--- a/pkgs/by-name/al/alienarena/package.nix
+++ b/pkgs/by-name/al/alienarena/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "alienarena";
     repo = "alienarena";
-    rev = version;
+    tag = version;
     hash = "sha256-ri0p/0onI5DU7kDxwdFxRyT1LQLVe89VNEYPXPgilOs=";
   };
 
diff --git a/pkgs/by-name/am/amd-blis/package.nix b/pkgs/by-name/am/amd-blis/package.nix
index fae23b5f4b8d..2d2e08e817b5 100644
--- a/pkgs/by-name/am/amd-blis/package.nix
+++ b/pkgs/by-name/am/amd-blis/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "amd";
     repo = "blis";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-hqb/Q1CBqtC4AXqHNd7voewGUD675hJ9IwvP3Mn9b+M=";
   };
 
diff --git a/pkgs/by-name/an/angsd/package.nix b/pkgs/by-name/an/angsd/package.nix
deleted file mode 100644
index b93b6a25b90c..000000000000
--- a/pkgs/by-name/an/angsd/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  htslib,
-  zlib,
-  bzip2,
-  xz,
-  curl,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "angsd";
-  version = "0.940";
-
-  src = fetchFromGitHub {
-    owner = "ANGSD";
-    repo = "angsd";
-    sha256 = "sha256-Ppxgy54pAnqJUzNX5c12NHjKTQyEEcPSpCEEVOyZ/LA=";
-    tag = finalAttrs.version;
-  };
-
-  patches = [
-    # Pull pending inclusion upstream patch for parallel buil fixes:
-    #   https://github.com/ANGSD/angsd/pull/590
-    (fetchpatch {
-      name = "parallel-make.patch";
-      url = "https://github.com/ANGSD/angsd/commit/89fd1d898078016df390e07e25b8a3eeadcedf43.patch";
-      hash = "sha256-KQgUfr3v8xc+opAm4qcSV2eaupztv4gzJJHyzJBCxqA=";
-    })
-  ];
-
-  buildInputs = [
-    htslib
-    zlib
-    bzip2
-    xz
-    curl
-    openssl
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "HTSSRC=systemwide"
-    "prefix=$(out)"
-  ];
-
-  meta = {
-    description = "Program for analysing NGS data";
-    homepage = "http://www.popgen.dk/angsd";
-    maintainers = [ lib.maintainers.bzizou ];
-    license = lib.licenses.gpl2;
-  };
-})
