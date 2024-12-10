From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvs: fixes for implicit function compile errors
Date: Tue, 10 Dec 2024 07:27:09 +0000
Message-ID: <363842.patch.f3b56903cd73@nixpkgs.nixlore.dev>
In-Reply-To: <363842@nixpkgs.nixlore.dev>
References: <363842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363842/commits/f3b56903cd734c5a84beb81970f94de627ccf5c5
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix the configure script when checking for stdlib.h to use return and
not exit to prevent build errors

define _GNU_SOURCE for fputs_unlocked
---
 pkgs/by-name/cv/cvs/config-fixes.diff | 26 ++++++++++++++++++++++++++
 pkgs/by-name/cv/cvs/package.nix       |  9 +++++----
 2 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cv/cvs/config-fixes.diff

diff --git a/pkgs/by-name/cv/cvs/config-fixes.diff b/pkgs/by-name/cv/cvs/config-fixes.diff
new file mode 100644
index 000000000000..505b35a5272b
--- /dev/null
+++ b/pkgs/by-name/cv/cvs/config-fixes.diff
@@ -0,0 +1,26 @@
+diff --git a/configure b/configure
+index 23034a7..f3a2d09 100755
+--- a/configure
++++ b/configure
+@@ -3568,8 +3568,8 @@ main ()
+   for (i = 0; i < 256; i++)
+     if (XOR (islower (i), ISLOWER (i))
+ 	|| toupper (i) != TOUPPER (i))
+-      exit(2);
+-  exit (0);
++      return (2);
++  return (0);
+ }
+ _ACEOF
+ rm -f conftest$ac_exeext
+@@ -6283,8 +6283,8 @@ main ()
+   for (i = 0; i < 256; i++)
+     if (XOR (islower (i), ISLOWER (i))
+ 	|| toupper (i) != TOUPPER (i))
+-      exit(2);
+-  exit (0);
++      return(2);
++  return (0);
+ }
+ _ACEOF
+ rm -f conftest$ac_exeext
diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index 7ec801503f76..4fbed4823c5c 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/Homebrew/formula-patches/24118ec737c7/cvs/vasnprintf-high-sierra-fix.diff";
       sha256 = "1ql6aaia7xkfq3vqhlw5bd2z2ywka82zk01njs1b2szn699liymg";
     })
+    # use return rather than exit when stdlib.h is not included to prevent
+    # features from being undetected due to compile errors
+    ./config-fixes.diff
   ];
 
   hardeningDisable = [ "fortify" "format" ];
@@ -34,16 +37,14 @@ stdenv.mkDerivation rec {
 
     # Required for cross-compilation.
     "cvs_cv_func_printf_ptr=yes"
+
+    "CFLAGS=-D_GNU_SOURCE"
   ];
 
   makeFlags = [
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.cc.isClang) {
-    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
-  };
-
   doCheck = false; # fails 1 of 1 tests
 
   meta = with lib; {
