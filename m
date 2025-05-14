From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] gopher: fix build for GCC 14
Date: Wed, 14 May 2025 10:23:40 +0000
Message-ID: <406990.patch.daa850a9f0e8@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/daa850a9f0e86efa6fd591a57cd372fe3832c6ff
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project's configure file tested if the C compiler worked by
compiling a small program, but that test program does not compile on GCC
14. This commit adds a patch which makes that test program work with GCC
14
---
 pkgs/by-name/go/gopher/int_main.patch | 13 +++++++++++++
 pkgs/by-name/go/gopher/package.nix    |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/go/gopher/int_main.patch

diff --git a/pkgs/by-name/go/gopher/int_main.patch b/pkgs/by-name/go/gopher/int_main.patch
new file mode 100644
index 000000000000..07024525b309
--- /dev/null
+++ b/pkgs/by-name/go/gopher/int_main.patch
@@ -0,0 +1,13 @@
+diff --git a/configure b/configure
+index 1b20711..79ce215 100644
+--- a/configure
++++ b/configure
+@@ -679,7 +679,7 @@ cat > conftest.$ac_ext << EOF
+ #line 680 "configure"
+ #include "confdefs.h"
+ 
+-main(){return(0);}
++int main(){return(0);}
+ EOF
+ if { (eval echo configure:685: \"$ac_link\") 1>&5; (eval $ac_link) 2>&5; } && test -s conftest${ac_exeext}; then
+   ac_cv_prog_cc_works=yes
diff --git a/pkgs/by-name/go/gopher/package.nix b/pkgs/by-name/go/gopher/package.nix
index adf5420fb72f..a2a0c04d82c8 100644
--- a/pkgs/by-name/go/gopher/package.nix
+++ b/pkgs/by-name/go/gopher/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
 
+  patches = [
+    ./int_main.patch # https://github.com/jgoerzen/gopher/pull/8
+  ];
+
   preConfigure = "export LIBS=-lncurses";
 
   meta = with lib; {
