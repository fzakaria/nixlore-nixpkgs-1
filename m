From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] guile_1_8_8: use template instead of sed to patch C code
Date: Fri, 04 Oct 2024 22:47:17 +0000
Message-ID: <346539.patch.aa2d49be015d@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/aa2d49be015d3e3b8a2a675d1854c196bbca4654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile_1_8_8/package.nix               |  6 ++++--
 .../guile_1_8_8/patches/0002-lt-dladdsearchdir.patch  | 11 +++++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile_1_8_8/patches/0002-lt-dladdsearchdir.patch

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index 1a7eb0d861e0..52369c9caf81 100644
--- a/pkgs/by-name/gu/guile_1_8_8/package.nix
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/0000-cpp-4.5.patch
     # Self explanatory
     ./patches/0001-CVE-2016-8605.patch
+    # Add path for library dir on Nixpkgs
+    ./patches/0002-lt-dladdsearchdir.patch
   ];
 
   outputs = [
@@ -69,8 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.withFeature false "threads")
     ];
 
-  preBuild = ''
-    sed -e '/lt_dlinit/a  lt_dladdsearchdir("'$out/lib'");' -i libguile/dynl.c
+  postPatch = ''
+    libdir=''${!outputLib} substituteAllInPlace libguile/dynl.c
   '';
 
   postInstall =
diff --git a/pkgs/by-name/gu/guile_1_8_8/patches/0002-lt-dladdsearchdir.patch b/pkgs/by-name/gu/guile_1_8_8/patches/0002-lt-dladdsearchdir.patch
new file mode 100644
index 000000000000..e6efe15f4577
--- /dev/null
+++ b/pkgs/by-name/gu/guile_1_8_8/patches/0002-lt-dladdsearchdir.patch
@@ -0,0 +1,11 @@
+diff -Naur guile-1.8.8/libguile/dynl.c guile-1.8.8-old/libguile/dynl.c
+--- guile-1.8.8-old/libguile/dynl.c	2010-12-13 15:24:39.000000000 -0200
++++ guile-1.8.8/libguile/dynl.c	2024-10-04 16:14:59.348444379 -0300
+@@ -113,6 +113,7 @@
+ sysdep_dynl_init ()
+ {
+   lt_dlinit ();
++  lt_dladdsearchdir("'@libdir@/lib'");
+ }
+ 
+ scm_t_bits scm_tc16_dynamic_obj;
