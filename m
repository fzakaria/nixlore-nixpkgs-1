From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gdc: fix race in compiling libdruntime
Date: Thu, 19 Oct 2023 02:39:05 +0000
Message-ID: <261947.patch.611360ca6ccb@nixpkgs.nixlore.dev>
In-Reply-To: <261947@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947/commits/611360ca6ccb9d2f9e2e1ab9d4d919743542c1f7
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/patches/gcc-13-libphobos.patch    | 12 ++++++++++++
 .../compilers/gcc/patches/libphobos.patch           | 13 +++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch b/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch
index 531bc769e44c..0241930b9cc6 100644
--- a/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch
+++ b/pkgs/development/compilers/gcc/patches/gcc-13-libphobos.patch
@@ -116,3 +116,15 @@ index 925c53c5f..b4bbde11a 100755
  
  ac_ext=d
  ac_compile='$GDC -c $GDCFLAGS conftest.$ac_ext >&5'
+diff --git a/libphobos/libdruntime/Makefile.in b/libphobos/libdruntime/Makefile.in
+index 797d6435a..ec5776f93 100644
+--- a/libphobos/libdruntime/Makefile.in
++++ b/libphobos/libdruntime/Makefile.in
+@@ -2488,6 +2488,7 @@ uninstall-am: uninstall-toolexeclibDATA \
+ 
+ .PRECIOUS: Makefile
+ 
++.NOTPARALLEL:
+ 
+ # Compile D into normal object files
+ .d.o:
diff --git a/pkgs/development/compilers/gcc/patches/libphobos.patch b/pkgs/development/compilers/gcc/patches/libphobos.patch
index a16ea5416ffb..004ffa37c8d0 100644
--- a/pkgs/development/compilers/gcc/patches/libphobos.patch
+++ b/pkgs/development/compilers/gcc/patches/libphobos.patch
@@ -117,3 +117,16 @@ index b3cb5f3..25adf2b 100755
  
  ac_ext=d
  ac_compile='$GDC -c $GDCFLAGS conftest.$ac_ext >&5'
+diff --git a/libphobos/libdruntime/Makefile.in b/libphobos/libdruntime/Makefile.in
+index cb2e372bc..02f79faf4 100644
+--- a/libphobos/libdruntime/Makefile.in
++++ b/libphobos/libdruntime/Makefile.in
+@@ -2329,6 +2329,8 @@ uninstall-am: uninstall-toolexeclibDATA \
+ .PRECIOUS: Makefile
+ 
+ 
++.NOTPARALLEL:
++
+ # Compile D into normal object files
+ .d.o:
+ 	$(GDC) $(GDCFLAGS) $(MULTIFLAGS) $(D_EXTRA_DFLAGS) -c -o $@ $<
