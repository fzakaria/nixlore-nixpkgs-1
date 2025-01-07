From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] openbsd.sysctl: init
Date: Tue, 07 Jan 2025 06:32:17 +0000
Message-ID: <371699.patch.71665fc90673@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/71665fc90673edd225e6cf426a7a8b1c79177e8f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/sysctl/no-perms.patch          | 13 +++++++++++++
 .../os-specific/bsd/openbsd/pkgs/sysctl/package.nix |  7 +++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/sysctl/no-perms.patch
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/no-perms.patch b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/no-perms.patch
new file mode 100644
index 000000000000..f89d9f2f3eef
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/no-perms.patch
@@ -0,0 +1,13 @@
+diff --git a/sbin/sysctl/Makefile b/sbin/sysctl/Makefile
+index 6454e1dc888..53ddf3f3038 100644
+--- a/sbin/sysctl/Makefile
++++ b/sbin/sysctl/Makefile
+@@ -5,8 +5,4 @@ MAN=	sysctl.8
+ 
+ CPPFLAGS+=	-D_LIBKVM
+ 
+-afterinstall:
+-	ln -sf ../../sbin/sysctl ${DESTDIR}/usr/sbin
+-	chown -h ${BINOWN}:${BINGRP} ${DESTDIR}/usr/sbin/sysctl
+-
+ .include <bsd.prog.mk>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
new file mode 100644
index 000000000000..a394b21ccc85
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
@@ -0,0 +1,7 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/sysctl";
+  patches = [ ./no-perms.patch ];
+}
