From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] openbsd: Add most packages from src/bin
Date: Tue, 07 Jan 2025 06:32:40 +0000
Message-ID: <371699.patch.7e447e6b5f2a@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/7e447e6b5f2a3978a0c0c3a8752e86a239e18d7f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/cat.nix     |  4 ++++
 .../bsd/openbsd/pkgs/chmod/no-sbin.patch      | 24 +++++++++++++++++++
 .../bsd/openbsd/pkgs/chmod/package.nix        |  6 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/cp.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/date.nix    |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/dd.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/df.nix      |  4 ++++
 .../bsd/openbsd/pkgs/domainname.nix           |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/echo.nix    |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/ed.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/expr.nix    |  4 ++++
 .../os-specific/bsd/openbsd/pkgs/hostname.nix |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/kill.nix    |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/ln.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/ls.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/md5.nix     |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix   |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/mt.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/mv.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/ps.nix      |  9 +++++++
 pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix     |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/rm.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix   |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix   |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/stty.nix    |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/sync.nix    |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/test.nix    |  4 ++++
 27 files changed, 135 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/chmod/no-sbin.patch
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/date.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/df.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/test.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
new file mode 100644
index 000000000000..da33a76ebcbd
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/cat";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/no-sbin.patch b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/no-sbin.patch
new file mode 100644
index 000000000000..df982c99d80e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/no-sbin.patch
@@ -0,0 +1,24 @@
+diff --git a/bin/chmod/Makefile b/bin/chmod/Makefile
+index 82854bae3a3..39813dc8882 100644
+--- a/bin/chmod/Makefile
++++ b/bin/chmod/Makefile
+@@ -3,17 +3,8 @@
+ PROG=	chmod
+ MAN=	chmod.1 chgrp.1 chown.8 chflags.1
+ LINKS=	${BINDIR}/chmod ${BINDIR}/chgrp \
+-	${BINDIR}/chmod /sbin/chown
+-
+-# XXX compatibility
+-afterinstall:
+-	(cd ${DESTDIR}/usr/sbin && \
+-	    ln -sf ../../sbin/chown . && \
+-	    ln -sf ../../bin/chgrp . && \
+-	    chown -h ${BINOWN}:${BINGRP} chown chgrp)
+-	(cd ${DESTDIR}/usr/bin && \
+-	    ln -sf ../../bin/chmod chflags && \
+-	    chown -h ${BINOWN}:${BINGRP} chflags)
++	${BINDIR}/chmod ${BINDIR}/chown \
++	${BINDIR}/chmod ${BINDIR}/chflags
+ 
+ 
+ .include <bsd.prog.mk>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
new file mode 100644
index 000000000000..79a75ecc1d94
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
@@ -0,0 +1,6 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/chmod";
+
+  patches = [ ./no-sbin.patch ];
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
new file mode 100644
index 000000000000..97bea47f2159
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/cp";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/date.nix b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
new file mode 100644
index 000000000000..a72871eaa2c5
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/date";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
new file mode 100644
index 000000000000..48c26288a7f0
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/dd";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/df.nix b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
new file mode 100644
index 000000000000..5563e13408b1
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/df";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
new file mode 100644
index 000000000000..e486133050e5
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/domainname";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
new file mode 100644
index 000000000000..438a7b552db3
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/echo";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
new file mode 100644
index 000000000000..d897b5f8f122
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/ed";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
new file mode 100644
index 000000000000..e79efb0da57e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/expr";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
new file mode 100644
index 000000000000..d6433e4fc600
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/hostname";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
new file mode 100644
index 000000000000..62fe71e879e9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/kill";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
new file mode 100644
index 000000000000..e4479146da63
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/ln";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
new file mode 100644
index 000000000000..814064ceaddf
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/ls";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
new file mode 100644
index 000000000000..784f150c2622
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/md5";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
new file mode 100644
index 000000000000..3f17118a3d81
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/mkdir";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
new file mode 100644
index 000000000000..e9be285a4636
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/mt";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
new file mode 100644
index 000000000000..ffdce887d6e5
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/mv";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
new file mode 100644
index 000000000000..402d86b723eb
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, libkvm }:
+mkDerivation {
+  path = "bin/ps";
+
+  buildInputs = [ libkvm ];
+  postPatch = ''
+    sed -i /DPADD/d $BSDSRCDIR/bin/ps/Makefile
+  '';
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
new file mode 100644
index 000000000000..aeafbb9b2f2b
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/pwd";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
new file mode 100644
index 000000000000..f96d361368d4
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/rm";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
new file mode 100644
index 000000000000..c716c585a579
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/rmdir";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
new file mode 100644
index 000000000000..fcfc313e15a4
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/sleep";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
new file mode 100644
index 000000000000..79d5132043a7
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/stty";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
new file mode 100644
index 000000000000..20ce42be239d
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/sync";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/test.nix b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
new file mode 100644
index 000000000000..d8d7baae1ad2
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "bin/test";
+}
