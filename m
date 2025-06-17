From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnum4: 1.4.19 -> 1.4.20 (take 2)
Date: Tue, 17 Jun 2025 07:33:47 +0000
Message-ID: <417460.patch.0382d0f93001@nixpkgs.nixlore.dev>
In-Reply-To: <417460@nixpkgs.nixlore.dev>
References: <417460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417460/commits/0382d0f93001f1aeda0bd64a387ff672d337d0fd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.gnu.org/archive/html/m4-announce/2025-05/msg00000.html
---
 pkgs/by-name/gn/gnum4/loong-fix-build.patch | 30 ---------------------
 pkgs/by-name/gn/gnum4/package.nix           | 10 ++++---
 2 files changed, 6 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnum4/loong-fix-build.patch

diff --git a/pkgs/by-name/gn/gnum4/loong-fix-build.patch b/pkgs/by-name/gn/gnum4/loong-fix-build.patch
deleted file mode 100644
index d5243357928b..000000000000
--- a/pkgs/by-name/gn/gnum4/loong-fix-build.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-[xen0n: this is https://github.com/sunhaiyong1978/CLFS-for-LoongArch/blob/1.0/patches/stack-direction-add-loongarch.patch with line number tweak, and change to generated file added as well.]
-From: Sun Haiyong <youbest@sina.com>
-Date: Tue, 31 Aug 2021 11:11:52 +0800
-Subject: [PATCH] stack-direction: Add support for loongarch CPU
-
-* m4/stack-direction.m4 (SV_STACK_DIRECTION): When the CPU is loongarch,
-set "sv_cv_stack_direction" to "-1" .
---- a/m4/stack-direction.m4
-+++ b/m4/stack-direction.m4
-@@ -31,6 +31,7 @@ AC_DEFUN([SV_STACK_DIRECTION],
-       i?86 | x86_64 | \
-       i860 | \
-       ia64 | \
-+      loongarch* | \
-       m32r | \
-       m68* | \
-       m88k | \
---- a/configure
-+++ b/configure
-@@ -46399,6 +46399,7 @@ else $as_nop
-       i?86 | x86_64 | \
-       i860 | \
-       ia64 | \
-+      loongarch* | \
-       m32r | \
-       m68* | \
-       m88k | \
--- 
-2.17.2
-
diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 1b264ffc1290..9e68eff198ec 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -11,15 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnum4";
-  version = "1.4.19";
+  version = "1.4.20";
 
   src = fetchurl {
     url = "mirror://gnu/m4/m4-${version}.tar.bz2";
-    sha256 = "sha256-swapHA/ZO8QoDPwumMt6s5gf91oYe+oyk4EfRSyJqMg=";
+    hash = "sha256-rGmJ7l0q7YFzl4BjDMLOCX4qZUb+uWpKVNs31GoUUuQ=";
   };
 
-  # https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-devel/m4/m4-1.4.19-r1.ebuild
-  patches = lib.optional stdenv.hostPlatform.isLoongArch64 ./loong-fix-build.patch;
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch =
@@ -35,6 +33,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Without the change the build fails on Darwin as https://hydra.nixos.org/build/300264726/nixlog/3/tail:
+  #   clean-temp.c:235:14: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "format" ];
+
   doCheck = false;
 
   configureFlags = [
