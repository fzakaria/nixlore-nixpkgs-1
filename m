From: "John Rodewald" <jnrodewald99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoconf-archive: patch ax_check_gl.m4
Date: Sun, 24 Nov 2024 13:35:15 +0000
Message-ID: <358713.patch.7fb8f0821a91@nixpkgs.nixlore.dev>
In-Reply-To: <358713@nixpkgs.nixlore.dev>
References: <358713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358713/commits/7fb8f0821a91aa354b4cf4b3f469349f175bcbc8
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/autoconf-archive/ax_check_gl.patch     | 22 +++++++++++++++++++
 pkgs/by-name/au/autoconf-archive/package.nix  |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/au/autoconf-archive/ax_check_gl.patch

diff --git a/pkgs/by-name/au/autoconf-archive/ax_check_gl.patch b/pkgs/by-name/au/autoconf-archive/ax_check_gl.patch
new file mode 100644
index 000000000000..58388d0eced6
--- /dev/null
+++ b/pkgs/by-name/au/autoconf-archive/ax_check_gl.patch
@@ -0,0 +1,22 @@
+diff --git a/m4/ax_check_gl.m4 b/m4/ax_check_gl.m4
+index 850d407..4c2e4ef 100644
+--- a/m4/ax_check_gl.m4
++++ b/m4/ax_check_gl.m4
+@@ -85,7 +85,7 @@
+ #   modified version of the Autoconf Macro, you may extend this special
+ #   exception to the GPL to apply to your modified version as well.
+ 
+-#serial 23
++#serial 24
+ 
+ # example gl program
+ m4_define([_AX_CHECK_GL_PROGRAM],
+@@ -187,7 +187,7 @@ AC_DEFUN([_AX_CHECK_GL_LINK_CV],
+ AC_DEFUN([_AX_CHECK_GL_MANUAL_LIBS_GENERIC], [
+   AS_IF([test -n "$GL_LIBS"],[], [
+     ax_check_gl_manual_libs_generic_extra_libs="$1"
+-    m4_if($1, [], m4_fatal([$0: argument must not be empty]))
++    m4_if($1, [], [m4_fatal([$0: argument must not be empty])])
+ 
+     _AX_CHECK_GL_SAVE_FLAGS([CFLAGS])
+     AC_SEARCH_LIBS([glBegin],[$ax_check_gl_manual_libs_generic_extra_libs], [
diff --git a/pkgs/by-name/au/autoconf-archive/package.nix b/pkgs/by-name/au/autoconf-archive/package.nix
index a507fd8094ef..d4915db01b8f 100644
--- a/pkgs/by-name/au/autoconf-archive/package.nix
+++ b/pkgs/by-name/au/autoconf-archive/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ xz ];
+  patches = [
+    ./ax_check_gl.patch
+  ];
 
   meta = with lib; {
     description = "Archive of autoconf m4 macros";
