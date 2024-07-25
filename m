From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] bupc: move to by-name
Date: Thu, 25 Jul 2024 20:40:11 +0000
Message-ID: <329997.patch.62ace478a658@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/62ace478a658b4c7c7d53ede4d1d099f5366f0f2
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bupc/package.nix            | 40 +++++++++++++++++++++
 pkgs/development/compilers/bupc/default.nix | 40 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/bu/bupc/package.nix
 delete mode 100644 pkgs/development/compilers/bupc/default.nix

diff --git a/pkgs/by-name/bu/bupc/package.nix b/pkgs/by-name/bu/bupc/package.nix
new file mode 100644
index 000000000000..ddec40e49cb9
--- /dev/null
+++ b/pkgs/by-name/bu/bupc/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, perl, coreutils }:
+
+stdenv.mkDerivation rec {
+  pname = "berkeley_upc";
+  version = "2020.12.0";
+
+  src = fetchurl {
+    url = "http://upc.lbl.gov/download/release/berkeley_upc-${version}.tar.gz";
+    sha256 = "sha256-JdpFORlXHpCQE+TivoQQnjQlxQN7C8BNfHvTOSwXbYQ=";
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  # Used during the configure phase
+  ENVCMD = "${coreutils}/bin/env";
+
+  buildInputs = [ perl ];
+
+  meta = with lib; {
+    description = "Compiler for the Berkely Unified Parallel C language";
+    longDescription = ''
+      Unified Parallel C (UPC) is an extension of the C programming language
+      designed for high performance computing on large-scale parallel
+      machines.The language provides a uniform programming model for both
+      shared and distributed memory hardware. The programmer is presented with
+      a single shared, partitioned address space, where variables may be
+      directly read and written by any processor, but each variable is
+      physically associated with a single processor. UPC uses a Single Program
+      Multiple Data (SPMD) model of computation in which the amount of
+      parallelism is fixed at program startup time, typically with a single
+      thread of execution per processor.
+    '';
+    homepage = "https://upc.lbl.gov/";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/development/compilers/bupc/default.nix b/pkgs/development/compilers/bupc/default.nix
deleted file mode 100644
index ddec40e49cb9..000000000000
--- a/pkgs/development/compilers/bupc/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, perl, coreutils }:
-
-stdenv.mkDerivation rec {
-  pname = "berkeley_upc";
-  version = "2020.12.0";
-
-  src = fetchurl {
-    url = "http://upc.lbl.gov/download/release/berkeley_upc-${version}.tar.gz";
-    sha256 = "sha256-JdpFORlXHpCQE+TivoQQnjQlxQN7C8BNfHvTOSwXbYQ=";
-  };
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  # Used during the configure phase
-  ENVCMD = "${coreutils}/bin/env";
-
-  buildInputs = [ perl ];
-
-  meta = with lib; {
-    description = "Compiler for the Berkely Unified Parallel C language";
-    longDescription = ''
-      Unified Parallel C (UPC) is an extension of the C programming language
-      designed for high performance computing on large-scale parallel
-      machines.The language provides a uniform programming model for both
-      shared and distributed memory hardware. The programmer is presented with
-      a single shared, partitioned address space, where variables may be
-      directly read and written by any processor, but each variable is
-      physically associated with a single processor. UPC uses a Single Program
-      Multiple Data (SPMD) model of computation in which the amount of
-      parallelism is fixed at program startup time, typically with a single
-      thread of execution per processor.
-    '';
-    homepage = "https://upc.lbl.gov/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85ad47e9d2c4..ebbb9b62760d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16586,8 +16586,6 @@ with pkgs;
 
   typescript = callPackage ../development/compilers/typescript { };
 
-  bupc = callPackage ../development/compilers/bupc { };
-
   ubports-click = python3Packages.callPackage ../development/tools/click { };
 
   uasm = callPackage ../development/compilers/uasm { };
