From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlkit: add necessary patch until fixed upstream
Date: Thu, 21 Dec 2023 10:54:29 +0000
Message-ID: <275803.patch.5854e0a8ed4f@nixpkgs.nixlore.dev>
In-Reply-To: <275803@nixpkgs.nixlore.dev>
References: <275803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275803/commits/5854e0a8ed4f05f97646da46c36b3f71259dd96f
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'install' target forgets to copy some .df files that are necessary
when MLKit is installed in a read-only location.

Also adds a checkPhase so issues like this will not go undetected next
time.
---
 pkgs/development/compilers/mlkit/default.nix  |  8 ++++++
 .../compilers/mlkit/install-df.patch          | 28 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/compilers/mlkit/install-df.patch

diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
index 220e25c39f4e..e872d99a2494 100644
--- a/pkgs/development/compilers/mlkit/default.nix
+++ b/pkgs/development/compilers/mlkit/default.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "mlkit" "mlkit_libs" ];
 
+  checkPhase = ''
+    touch empty.sml
+    mlkit -o empty empty.sml
+    ./empty
+  '';
+
+  patches = [ ./install-df.patch ];
+
   meta = with lib; {
     description = "Standard ML Compiler and Toolkit";
     homepage = "https://elsman.com/mlkit/";
diff --git a/pkgs/development/compilers/mlkit/install-df.patch b/pkgs/development/compilers/mlkit/install-df.patch
new file mode 100644
index 000000000000..c8892e0f453c
--- /dev/null
+++ b/pkgs/development/compilers/mlkit/install-df.patch
@@ -0,0 +1,28 @@
+diff --git a/Makefile.in b/Makefile.in
+index 55ab82a1..326abe2a 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -96,7 +96,7 @@ install_smltojs_basislibs:
+ 	$(MKDIR) $(LIBDIR)/basis
+ 	$(INSTALLDATA) -p js/basis/*.{sml,sig,mlb} $(LIBDIR)/basis
+ 	$(MKDIR) $(LIBDIR)/basis/MLB/Js/
+-	$(INSTALLDATA) -p js/basis/MLB/Js/*.{d,eb,eb1,lnk,js} $(LIBDIR)/basis/MLB/Js
++	$(INSTALLDATA) -p js/basis/MLB/Js/*.{d,eb,eb1,lnk,js,df} $(LIBDIR)/basis/MLB/Js
+ 
+ .PHONY: install_mlkit_basislibs
+ install_mlkit_basislibs:
+@@ -110,10 +110,10 @@ install_mlkit_basislibs:
+ 	$(MKDIR) $(LIBDIR)/basis/io/MLB/RI_GC
+ 	$(MKDIR) $(LIBDIR)/basis/io/MLB/RI_GC_PROF
+ 	$(MKDIR) $(LIBDIR)/basis/io/MLB/RI_PROF
+-	$(INSTALLDATA) -p basis/MLB/RI/*.{d,eb,eb1,lnk,o} $(LIBDIR)/basis/MLB/RI
+-	$(INSTALLDATA) -p basis/MLB/RI_GC/*.{d,eb,eb1,lnk,o} $(LIBDIR)/basis/MLB/RI_GC
+-	$(INSTALLDATA) -p basis/MLB/RI_PROF/*.{d,eb,eb1,lnk,o,rev} $(LIBDIR)/basis/MLB/RI_PROF
+-	$(INSTALLDATA) -p basis/MLB/RI_GC_PROF/*.{d,eb,eb1,lnk,o,rev} $(LIBDIR)/basis/MLB/RI_GC_PROF
++	$(INSTALLDATA) -p basis/MLB/RI/*.{d,eb,eb1,lnk,o,df} $(LIBDIR)/basis/MLB/RI
++	$(INSTALLDATA) -p basis/MLB/RI_GC/*.{d,eb,eb1,lnk,o,df} $(LIBDIR)/basis/MLB/RI_GC
++	$(INSTALLDATA) -p basis/MLB/RI_PROF/*.{d,eb,eb1,lnk,o,rev,df} $(LIBDIR)/basis/MLB/RI_PROF
++	$(INSTALLDATA) -p basis/MLB/RI_GC_PROF/*.{d,eb,eb1,lnk,o,rev,df} $(LIBDIR)/basis/MLB/RI_GC_PROF
+ 	$(INSTALLDATA) -p basis/io/MLB/RI/*.{d,eb,eb1,lnk,o} $(LIBDIR)/basis/io/MLB/RI
+ 	$(INSTALLDATA) -p basis/io/MLB/RI_GC/*.{d,eb,eb1,lnk,o} $(LIBDIR)/basis/io/MLB/RI_GC
+ 	$(INSTALLDATA) -p basis/io/MLB/RI_PROF/*.{d,eb,eb1,lnk,o,rev} $(LIBDIR)/basis/io/MLB/RI_PROF
