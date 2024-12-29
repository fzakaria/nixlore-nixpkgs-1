From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdome2: fix build with GCC14
Date: Sun, 29 Dec 2024 14:08:20 +0000
Message-ID: <369133.patch.437e13352388@nixpkgs.nixlore.dev>
In-Reply-To: <369133@nixpkgs.nixlore.dev>
References: <369133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369133/commits/437e133523880b5f789306608552ee1bad532fe2
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdome2/configure.patch | 11 +++++++++++
 pkgs/by-name/gd/gdome2/package.nix     |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdome2/configure.patch

diff --git a/pkgs/by-name/gd/gdome2/configure.patch b/pkgs/by-name/gd/gdome2/configure.patch
new file mode 100644
index 000000000000..360bb8711e9a
--- /dev/null
+++ b/pkgs/by-name/gd/gdome2/configure.patch
@@ -0,0 +1,11 @@
+--- a/configure	2024-12-29 14:19:55.616708624 +0100
++++ b/configure	2024-12-29 14:19:43.876864480 +0100
+@@ -1206,7 +1206,7 @@
+ #line 1207 "configure"
+ #include "confdefs.h"
+ 
+-main(){return(0);}
++int main(){return(0);}
+ EOF
+ if { (eval echo configure:1212: \"$ac_link\") 1>&5; (eval $ac_link) 2>&5; } && test -s conftest${ac_exeext}; then
+   ac_cv_prog_cc_works=yes
diff --git a/pkgs/by-name/gd/gdome2/package.nix b/pkgs/by-name/gd/gdome2/package.nix
index 463e87073f85..2d73596a1225 100644
--- a/pkgs/by-name/gd/gdome2/package.nix
+++ b/pkgs/by-name/gd/gdome2/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
   patches = [
     ./xml-document.patch
     ./fno-common.patch
+    ./configure.patch
   ];
 
   meta = with lib; {
