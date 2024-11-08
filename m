From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: fix cross compilation for aarch64
Date: Fri, 08 Nov 2024 19:50:56 +0000
Message-ID: <354575.patch.7151986e2bae@nixpkgs.nixlore.dev>
In-Reply-To: <354575@nixpkgs.nixlore.dev>
References: <354575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354575/commits/7151986e2baef58094a0b131ae30453c04213117
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix          |  4 ++
 .../security/sudo/fix-cross-compilation.patch | 44 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/security/sudo/fix-cross-compilation.patch

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index d238ef3166c6..4868724aac42 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wNhNeX8GtzL8Vz0LeYroMSjCvDMFIFfwW1YOxry/oD0=";
   };
 
+  # The bump to version 1.9.16 broke cross compilation for aarch64.
+  # This patch revert https://github.com/sudo-project/sudo/commit/920710b186ad11205b7f4969178555cd5fe23e20
+  patches = [ ./fix-cross-compilation.patch ];
+
   prePatch = ''
     # do not set sticky bit in nix store
     substituteInPlace src/Makefile.in --replace 04755 0755
diff --git a/pkgs/tools/security/sudo/fix-cross-compilation.patch b/pkgs/tools/security/sudo/fix-cross-compilation.patch
new file mode 100644
index 000000000000..bc2ea0c4c43e
--- /dev/null
+++ b/pkgs/tools/security/sudo/fix-cross-compilation.patch
@@ -0,0 +1,44 @@
+diff --git a/configure b/configure
+index 18eb2bdf2..8b349d18e 100755
+--- a/configure
++++ b/configure
+@@ -24918,20 +24918,6 @@ printf "%s\n" "$as_me: WARNING: Replacing missing/broken (v)snprintf() with sudo
+ 
+ printf "%s\n" "#define PREFER_PORTABLE_SNPRINTF 1" >>confdefs.h
+ 
+-fi
+-if test X"$ac_cv_build_prog_cc_c99" != X"no"
+-then :
+-
+-    # If we have a C99 compiler and are cross-compiling, assume
+-    # C99-compliant v?snprintf().
+-    if test X"$ac_cv_have_working_snprintf$ac_cv_have_working_vsnprintf" = X"crosscross"
+-then :
+-
+-	ac_cv_have_working_snprintf=yes
+-	ac_cv_have_working_vsnprintf=yes
+-
+-fi
+-
+ fi
+ if test X"$ac_cv_have_working_snprintf$ac_cv_have_working_vsnprintf" = X"yesyes"
+ then :
+diff --git a/configure.ac b/configure.ac
+index 28b63ef0d..bceb9d6ff 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -3061,14 +3061,6 @@ AS_IF([test X"$sudo_mktemp" = X"yes"], [
+     COMPAT_TEST_PROGS="${COMPAT_TEST_PROGS}${COMPAT_TEST_PROGS+ }mktemp_test"
+ ])
+ AX_FUNC_SNPRINTF
+-AS_IF([test X"$ac_cv_prog_cc_c99" != X"no"], [
+-    # If we have a C99 compiler and are cross-compiling, assume
+-    # C99-compliant v?snprintf().
+-    AS_IF([test X"$ac_cv_have_working_snprintf$ac_cv_have_working_vsnprintf" = X"crosscross"], [
+-	ac_cv_have_working_snprintf=yes
+-	ac_cv_have_working_vsnprintf=yes
+-    ])
+-])
+ AS_IF([test X"$ac_cv_have_working_snprintf$ac_cv_have_working_vsnprintf" = X"yesyes"], [
+     # System has a C99-compliant v?snprintf(), check for v?asprintf()
+     AC_CHECK_FUNCS([asprintf], [], [
