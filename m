From: "Patryk Sondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix cross-compile with python
Date: Wed, 20 Dec 2023 22:16:31 +0000
Message-ID: <275731.patch.986931a32f5c@nixpkgs.nixlore.dev>
In-Reply-To: <275731@nixpkgs.nixlore.dev>
References: <275731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275731/commits/986931a32f5c22e1bf8d5a8dd2782856e56d1afb
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix   |  4 +-
 .../misc/gdb/fix-cross-compile-python.patch   | 55 +++++++++++++++++++
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/misc/gdb/fix-cross-compile-python.patch

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 6dc6be7f442a..ab5cac1652ce 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -25,7 +25,7 @@
   sourceHighlight,
   libiconv,
 
-  pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin,
+  pythonSupport ? !stdenv.hostPlatform.isCygwin,
   python3 ? null,
   enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform elfutils,
   elfutils,
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
   patches =
     [
       ./debug-info-from-env.patch
+      ./fix-cross-compile-python.patch
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       ./darwin-target-match.patch
@@ -167,6 +168,7 @@ stdenv.mkDerivation rec {
       "--with-auto-load-safe-path=${builtins.concatStringsSep ":" safePaths}"
     ]
     ++ lib.optional (!pythonSupport) "--without-python"
+    ++ lib.optional pythonSupport "--with-python=${python3.pythonOnBuildForHost.interpreter}"
     ++ lib.optional stdenv.hostPlatform.isMusl "--disable-nls"
     ++ lib.optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
     ++ lib.optional enableDebuginfod "--with-debuginfod=yes"
diff --git a/pkgs/development/tools/misc/gdb/fix-cross-compile-python.patch b/pkgs/development/tools/misc/gdb/fix-cross-compile-python.patch
new file mode 100644
index 000000000000..bff604f1710a
--- /dev/null
+++ b/pkgs/development/tools/misc/gdb/fix-cross-compile-python.patch
@@ -0,0 +1,55 @@
+--- a/gdb/python/python-config.py	(revision fa93e88f754e10dfb60dd4c9bf9cef858d4c7e4a)
++++ b/gdb/python/python-config.py	(revision 1605cab3f0f578a75778efdc4c380bbb8463ad6f)
+@@ -1,6 +1,15 @@
+ # Program to fetch python compilation parameters.
+ # Copied from python-config of the 2.7 release.
+
++# In this script, we should only use the following to retrieve configuration values:
++# - `sysconfig.get_config_var`
++# - `sysconfig.get_platform`
++# This is because certain variables may return invalid data during cross-compilation, for example:
++# - sys.prefix -> Use sysconfig.get_config_var("prefix") instead.
++# - sysconfig.get_path("include") -> Don't use, it may return paths for native python, not our target python
++# - os.name -> Use sysconfig.get_platform() for platform detection.
++
++
+ import getopt
+ import os
+ import sys
+@@ -26,7 +35,7 @@
+
+ pyver = sysconfig.get_config_var("VERSION")
+ getvar = sysconfig.get_config_var
+-abiflags = getattr(sys, "abiflags", "")
++abiflags = getvar("ABIFLAGS")
+
+ opt_flags = [flag for (flag, val) in opts]
+
+@@ -49,15 +58,14 @@
+
+ for opt in opt_flags:
+     if opt == "--prefix":
+-        print(to_unix_path(os.path.normpath(sys.prefix)))
++        print(to_unix_path(os.path.normpath(getvar("prefix"))))
+
+     elif opt == "--exec-prefix":
+-        print(to_unix_path(os.path.normpath(sys.exec_prefix)))
++        print(to_unix_path(os.path.normpath(getvar("exec_prefix"))))
+
+     elif opt in ("--includes", "--cflags"):
+         flags = [
+-            "-I" + sysconfig.get_path("include"),
+-            "-I" + sysconfig.get_path("platinclude"),
++            "-I" + getvar("INCLUDEPY"),
+         ]
+         if opt == "--cflags":
+             flags.extend(getvar("CFLAGS").split())
+@@ -76,7 +84,7 @@
+                 if getvar("LIBPL") is not None:
+                     libs.insert(0, "-L" + getvar("LIBPL"))
+                 elif os.name == "nt":
+-                    libs.insert(0, "-L" + os.path.normpath(sys.prefix) + "/libs")
++                    libs.insert(0, "-L" + os.path.normpath(getvar("prefix")) + "/libs")
+             if getvar("LINKFORSHARED") is not None:
+                 libs.extend(getvar("LINKFORSHARED").split())
+         print(to_unix_path(" ".join(libs)))
