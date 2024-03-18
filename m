From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: 0.7.4 -> 0.8.0
Date: Mon, 18 Mar 2024 11:56:34 +0000
Message-ID: <296889.patch.819e05d13d19@nixpkgs.nixlore.dev>
In-Reply-To: <296889@nixpkgs.nixlore.dev>
References: <296889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296889/commits/819e05d13d195b9bfcabc9ce7ead11baa7bf90d5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a5/a52dec/package.nix            | 44 +++++++++++++++++++
 pkgs/development/libraries/a52dec/default.nix | 34 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/a5/a52dec/package.nix
 delete mode 100644 pkgs/development/libraries/a52dec/default.nix

diff --git a/pkgs/by-name/a5/a52dec/package.nix b/pkgs/by-name/a5/a52dec/package.nix
new file mode 100644
index 000000000000..048b96787a79
--- /dev/null
+++ b/pkgs/by-name/a5/a52dec/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "a52dec";
+  version = "0.8.0";
+
+  src = fetchFromGitLab {
+    domain = "git.adelielinux.org";
+    owner = "community";
+    repo = "a52dec";
+    rev = "v${version}";
+    hash = "sha256-Z4riiwetJkhQYa+AD8qOiwB1+cuLbOyN/g7D8HM8Pkw=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = [
+    "--enable-shared"
+    # Define inline as __attribute__ ((__always_inline__))
+    "ac_cv_c_inline=yes"
+  ];
+
+  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
+
+  # fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS" on i686
+  # which can also be fixed with
+  # hardeningDisable = lib.optional stdenv.isi686 "pic";
+  # but it's better to disable tests than loose ASLR on i686
+  doCheck = !stdenv.isi686;
+
+  meta = with lib; {
+    description = "ATSC A/52 stream decoder";
+    homepage = "https://liba52.sourceforge.io/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ wegank ];
+    mainProgram = "a52dec";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
deleted file mode 100644
index fdb309c634da..000000000000
--- a/pkgs/development/libraries/a52dec/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "a52dec";
-  version = "0.7.4";
-
-  src = fetchurl {
-    url = "https://liba52.sourceforge.io/files/${pname}-${version}.tar.gz";
-    sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
-  };
-
-  configureFlags = [
-    "--enable-shared"
-    # Define inline as __attribute__ ((__always_inline__))
-    "ac_cv_c_inline=yes"
-  ];
-
-  makeFlags = [
-    "AR=${stdenv.cc.targetPrefix}ar"
-  ];
-
-  # fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS" on i686
-  # which can also be fixed with
-  # hardeningDisable = lib.optional stdenv.isi686 "pic";
-  # but it's better to disable tests than loose ASLR on i686
-  doCheck = !stdenv.isi686;
-
-  meta = with lib; {
-    description = "ATSC A/52 stream decoder";
-    homepage = "https://liba52.sourceforge.io/";
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c73738fe4573..8310d2407400 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20212,8 +20212,6 @@ with pkgs;
 
   ### DEVELOPMENT / LIBRARIES
 
-  a52dec = callPackage ../development/libraries/a52dec { };
-
   aalib = callPackage ../development/libraries/aalib { };
 
   abseil-cpp_202103 = callPackage ../development/libraries/abseil-cpp/202103.nix {
