From: "George Macon" <george.macon@gtri.gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrace: init at 6.6.7
Date: Thu, 01 Feb 2024 18:58:09 +0000
Message-ID: <285606.patch.bc93e48b3763@nixpkgs.nixlore.dev>
In-Reply-To: <285606@nixpkgs.nixlore.dev>
References: <285606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285606/commits/bc93e48b3763afdb044615461e711481206cc8e5
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcptrace/fix-owners.patch | 16 +++++++
 pkgs/by-name/tc/tcptrace/package.nix      | 54 +++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcptrace/fix-owners.patch
 create mode 100644 pkgs/by-name/tc/tcptrace/package.nix

diff --git a/pkgs/by-name/tc/tcptrace/fix-owners.patch b/pkgs/by-name/tc/tcptrace/fix-owners.patch
new file mode 100644
index 000000000000..1b725f05087a
--- /dev/null
+++ b/pkgs/by-name/tc/tcptrace/fix-owners.patch
@@ -0,0 +1,16 @@
+Index: tcptrace-6.6.1/Makefile.in
+===================================================================
+--- tcptrace-6.6.1.orig/Makefile.in
+--- tcptrace-6.6.1/Makefile.in
+@@ -286,9 +286,9 @@
+ # just a quick installation rule
+ INSTALL = ./install-sh -c
+ install: tcptrace install-man
+-	$(INSTALL) -m 755 -o bin -g bin tcptrace ${BINDIR}/tcptrace
++	$(INSTALL) -m 755 tcptrace ${BINDIR}/tcptrace
+ install-man: 
+-	$(INSTALL) -m 444 -o bin -g bin tcptrace.man $(MANDIR)/man1/tcptrace.1
++	$(INSTALL) -m 444 tcptrace.man $(MANDIR)/man1/tcptrace.1
+ 
+ 
+ 
diff --git a/pkgs/by-name/tc/tcptrace/package.nix b/pkgs/by-name/tc/tcptrace/package.nix
new file mode 100644
index 000000000000..146b15e67368
--- /dev/null
+++ b/pkgs/by-name/tc/tcptrace/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  libpcap,
+}:
+stdenv.mkDerivation (final: {
+  name = "tcptrace";
+  version = "6.6.7";
+
+  srcs = [
+    (fetchurl {
+      # Home page was down on 2024-02-01, so use Debian mirror as fallback.
+      urls = [
+        "http://www.tcptrace.org/download/tcptrace-${final.version}.tar.gz"
+        "mirror://debian/pool/main/t/tcptrace/tcptrace_${final.version}.orig.tar.gz"
+      ];
+      hash = "sha256-YzgKQFGTPKCJeUdqnfxvlZMIvJ9g1FJVIC44jrVpEL0=";
+    })
+    (fetchurl {
+      url = "mirror://debian/pool/main/t/tcptrace/tcptrace_6.6.7-6.debian.tar.xz";
+      hash = "sha256-8rkwzdXcDOc3kACvrlyTQsnSw6AJgy6xA0YrECu63gY=";
+    })
+  ];
+  sourceRoot = "tcptrace-${final.version}";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  setOutputFlags = false;
+
+  patches = [ ./fix-owners.patch ];
+  prePatch = ''
+    patches_deb=(../debian/patches/bug*)
+    patches+=" ''${patches_deb[*]}"
+  '';
+
+  buildInputs = [ libpcap ];
+  makeFlags = [
+    "BINDIR=${placeholder "out"}/bin"
+    "MANDIR=${placeholder "man"}/share/man"
+  ];
+
+  meta = {
+    description = "Tool for analysis of TCP dump files";
+    homepage = "http://www.tcptrace.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.gmacon ];
+    mainProgram = "tcptrace";
+    platforms = lib.platforms.unix;
+  };
+})
