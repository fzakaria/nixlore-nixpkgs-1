From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openbsd.{compat,compatHook}: init
Date: Tue, 05 Nov 2024 23:41:01 +0000
Message-ID: <353935.patch.d48f526db36c@nixpkgs.nixlore.dev>
In-Reply-To: <353935@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935/commits/d48f526db36ce5db3c3ef87079cd2feed3630e8c
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBSD does not provide a compatibility library for running
build tools on other OSes, but we still need one.
`openbsd.compat` inspired by the `freebsd.compat` package and provides
a header-only compatibility layer that can be used across multiple
openbsd build packages. The source is included in the nixpkgs tree
because it functions similarly to per-package patches.

`openbsd.compatHook` provides a build hook that can be added into
`extraNativeBuildInputs` to include `compat` in the library search
path as a system library.
---
 .../bsd/openbsd/pkgs/compat/include/err.h     | 30 +++++++++++++++++++
 .../bsd/openbsd/pkgs/compat/include/fcntl.h   |  6 ++++
 .../openbsd/pkgs/compat/include/sys/cdefs.h   |  4 +++
 .../openbsd/pkgs/compat/include/sys/dirent.h  |  1 +
 .../openbsd/pkgs/compat/include/sys/endian.h  |  2 ++
 .../openbsd/pkgs/compat/include/sys/types.h   | 10 +++++++
 .../bsd/openbsd/pkgs/compat/include/unistd.h  |  8 +++++
 .../bsd/openbsd/pkgs/compat/include/util.h    |  1 +
 .../bsd/openbsd/pkgs/compat/package.nix       | 16 ++++++++++
 .../bsd/openbsd/pkgs/compatHook/package.nix   | 13 ++++++++
 .../bsd/openbsd/pkgs/compatHook/setup-hook.sh |  5 ++++
 11 files changed, 96 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/err.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/fcntl.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/cdefs.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/endian.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/types.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/unistd.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/include/util.h
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/compatHook/setup-hook.sh

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/err.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/err.h
new file mode 100644
index 000000000000..8ff38a621743
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/err.h
@@ -0,0 +1,30 @@
+#pragma once
+#include_next <err.h>
+
+#include <errno.h>
+#include <stdarg.h>
+static inline void __attribute__((__format__(printf, 3, 4)))
+errc(int eval, int code, const char *fmt, ...) {
+  // verr uses the error code from errno
+  // No need to keep the old value since this is noreturn anyway
+  errno = code;
+
+  va_list args;
+  va_start(args, fmt);
+  verr(eval, fmt, args);
+  va_end(args);
+}
+
+static inline void __attribute__((__format__(printf, 2, 3)))
+warnc(int code, const char *fmt, ...) {
+  // verr uses the error code from errno
+  int old_errno = errno;
+  errno = code;
+
+  va_list args;
+  va_start(args, fmt);
+  vwarn(fmt, args);
+  va_end(args);
+
+  errno = old_errno;
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/fcntl.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/fcntl.h
new file mode 100644
index 000000000000..d8bb61a2291d
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/fcntl.h
@@ -0,0 +1,6 @@
+#pragma once
+#include_next <fcntl.h>
+
+// Linux doesn't let you lock during open, make these do nothing
+#define O_EXLOCK 0
+#define O_SHLOCK 0
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/cdefs.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/cdefs.h
new file mode 100644
index 000000000000..ea433160ad7c
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/cdefs.h
@@ -0,0 +1,4 @@
+#include_next <sys/cdefs.h>
+
+#define __packed __attribute__((__packed__))
+#define __aligned(x) __attribute__((__aligned__(x)))
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
new file mode 100644
index 000000000000..d66bbdf7b613
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
@@ -0,0 +1 @@
+#include <dirent.h>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/endian.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/endian.h
new file mode 100644
index 000000000000..9abc15484c51
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/endian.h
@@ -0,0 +1,2 @@
+// Seems to be the only header for htonl
+#include <netinet/in.h>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/types.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/types.h
new file mode 100644
index 000000000000..dc2578a8a1bb
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/types.h
@@ -0,0 +1,10 @@
+#include_next <sys/types.h>
+
+// for makedev, major, minor
+#include <sys/sysmacros.h>
+
+// For htonl, htons, etc.
+#include <arpa/inet.h>
+
+// for uint32_t etc.
+#include <stdint.h>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/unistd.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/unistd.h
new file mode 100644
index 000000000000..a52d202801f9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/unistd.h
@@ -0,0 +1,8 @@
+#pragma once
+
+#include_next <unistd.h>
+
+// Reimplementing pledge and unvail with seccomp would be a pain,
+// so do nothing but claim they succeeded
+static int pledge(const char *, const char *) { return 0; }
+static int unveil(const char *, const char *) { return 0; }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/util.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/util.h
new file mode 100644
index 000000000000..a12c43b15a9e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/util.h
@@ -0,0 +1 @@
+#include <sys/types.h>
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
new file mode 100644
index 000000000000..69d457a180d8
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
@@ -0,0 +1,16 @@
+{ runCommand, lib }:
+
+runCommand "openbsd-compat"
+  {
+    include = ./include;
+
+    meta = with lib; {
+      description = "A header-only library for running OpenBSD software on Linux";
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [ artemist ];
+    };
+  }
+  ''
+    mkdir -p $out
+    cp -R $include $out/include
+  ''
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
new file mode 100644
index 000000000000..3678b60f658b
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
@@ -0,0 +1,13 @@
+{
+  stdenv,
+  makeSetupHook,
+  compat,
+}:
+
+makeSetupHook {
+  name = "openbsd-compat-hook";
+  substitutions = {
+    inherit compat;
+    inherit (stdenv.cc) suffixSalt;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/setup-hook.sh
new file mode 100644
index 000000000000..af70cb4bcc8a
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/setup-hook.sh
@@ -0,0 +1,5 @@
+useOpenBSDCompat () {
+  export NIX_CFLAGS_COMPILE_@suffixSalt@+="-I@compat@/include"
+}
+
+postHooks+=(useOpenBSDCompat)
