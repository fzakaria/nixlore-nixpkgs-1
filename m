From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] cocom-tool-set: init at 0.996
Date: Thu, 07 Nov 2024 04:29:25 +0000
Message-ID: <354137.patch.b6262e05e9cc@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/b6262e05e9cc883dd94345d13e24d7d53af7b6cb
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom-tool-set/package.nix    | 28 +++++++++++++
 .../co/cocom-tool-set/remove-lto.patch        | 42 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/co/cocom-tool-set/package.nix
 create mode 100644 pkgs/by-name/co/cocom-tool-set/remove-lto.patch

diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
new file mode 100644
index 000000000000..c0a3409c04a0
--- /dev/null
+++ b/pkgs/by-name/co/cocom-tool-set/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  bison,
+}:
+stdenv.mkDerivation {
+  pname = "cocom";
+  version = "0.996";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/cocom/git";
+    sha256 = "sha256-utLafkznMC4LrZgF6vKehtIGMwNMwLP9M9Nwu/RyWio=";
+    rev = "64ee80224aa13f9944d439f3f90862ca76158705";
+  };
+
+  nativeBuildInputs = [ bison ];
+
+  patches = [ ./remove-lto.patch ];
+
+  meta = {
+    description = "Tool set oriented towards the creation of compilers";
+    homepage = "https://cocom.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/co/cocom-tool-set/remove-lto.patch b/pkgs/by-name/co/cocom-tool-set/remove-lto.patch
new file mode 100644
index 000000000000..0726a1b8b016
--- /dev/null
+++ b/pkgs/by-name/co/cocom-tool-set/remove-lto.patch
@@ -0,0 +1,42 @@
+diff --git a/configure b/configure
+index 574cbe9..0dc2aa0 100755
+--- a/configure
++++ b/configure
+@@ -5858,37 +5858,6 @@ rm -f core conftest.err conftest.$ac_objext conftest.$ac_ext
+     CXXFLAGS="`echo $CXXFLAGS|sed s/-O2//` -O3"
+   fi
+ 
+-  my_save_cflags="$CFLAGS"
+-  CFLAGS=-flto
+-  { $as_echo "$as_me:${as_lineno-$LINENO}: checking whether CC supports -flto" >&5
+-$as_echo_n "checking whether CC supports -flto... " >&6; }
+-  cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+-/* end confdefs.h.  */
+-
+-int
+-main ()
+-{
+-
+-  ;
+-  return 0;
+-}
+-_ACEOF
+-if ac_fn_c_try_compile "$LINENO"; then :
+-  { $as_echo "$as_me:${as_lineno-$LINENO}: result: yes" >&5
+-$as_echo "yes" >&6; }
+-      lto=yes
+-else
+-  { $as_echo "$as_me:${as_lineno-$LINENO}: result: no" >&5
+-$as_echo "no" >&6; }
+-
+-fi
+-rm -f core conftest.err conftest.$ac_objext conftest.$ac_ext
+-  CFLAGS="$my_save_cflags"
+-  if test "$lto" = yes; then
+-    CFLAGS="`echo $CFLAGS` -flto"
+-    CXXFLAGS="`echo $CXXFLAGS` -flto"
+-  fi
+-
+   system=`uname -m`
+   case $system in
+ 	i386*|i486*|i586*|i686*)
