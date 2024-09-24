From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: add support for netbsd
Date: Tue, 24 Sep 2024 08:10:49 +0000
Message-ID: <344157.patch.7c1452d7dc10@nixpkgs.nixlore.dev>
In-Reply-To: <344157@nixpkgs.nixlore.dev>
References: <344157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344157/commits/7c1452d7dc1069fee0e186034b71e464a25d9394
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/bsd-cross.patch            | 28 +++++++++++++++++++
 .../interpreters/python/cpython/default.nix   |  6 ++--
 .../python/cpython/freebsd-cross.patch        | 22 ---------------
 3 files changed, 31 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/cpython/bsd-cross.patch
 delete mode 100644 pkgs/development/interpreters/python/cpython/freebsd-cross.patch

diff --git a/pkgs/development/interpreters/python/cpython/bsd-cross.patch b/pkgs/development/interpreters/python/cpython/bsd-cross.patch
new file mode 100644
index 000000000000..7de90505531f
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/bsd-cross.patch
@@ -0,0 +1,28 @@
+diff --git a/configure.ac b/configure.ac
+index d0d5405028..143e8ddfd5 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -559,6 +559,12 @@ then
+ 	*-*-wasi)
+ 	    ac_sys_system=WASI
+ 	    ;;
++	*-*-freebsd)
++	    ac_sys_system=FreeBSD
++	    ;;
++	*-*-netbsd)
++	    ac_sys_system=NetBSD
++	    ;;
+ 	*)
+ 		# for now, limit cross builds to known configurations
+ 		MACHDEP="unknown"
+@@ -619,6 +625,9 @@ if test "$cross_compiling" = yes; then
+ 	wasm32-*-* | wasm64-*-*)
+ 		_host_cpu=$host_cpu
+ 		;;
++	x86_64-*-freebsd|x86_64-*-netbsd)
++		_host_cpu=x86_64
++		;;
+ 	*)
+ 		# for now, limit cross builds to known configurations
+ 		MACHDEP="unknown"
+
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 56e0be3ea59c..0bd2f20d9c62 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -307,11 +307,11 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     # (since it will do a futile invocation of gcc (!) to find
     # libuuid, slowing down program startup a lot).
     noldconfigPatch
-  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.isFreeBSD) [
+  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.isFreeBSD || stdenv.hostPlatform.isNetBSD)) [
     # Cross compilation only supports a limited number of "known good"
     # configurations. If you're reading this and it's been a long time
     # since this diff, consider submitting this patch upstream!
-    ./freebsd-cross.patch
+    ./bsd-cross.patch
   ] ++ optionals (pythonOlder "3.13") [
     # Make sure that the virtualenv activation scripts are
     # owner-writable, so venvs can be recreated without permission
@@ -684,7 +684,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.psfl;
     pkgConfigModules = [ "python3" ];
-    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows ++ platforms.freebsd;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows ++ platforms.freebsd ++ platforms.netbsd;
     mainProgram = executable;
   };
 })
diff --git a/pkgs/development/interpreters/python/cpython/freebsd-cross.patch b/pkgs/development/interpreters/python/cpython/freebsd-cross.patch
deleted file mode 100644
index 71b45bfead27..000000000000
--- a/pkgs/development/interpreters/python/cpython/freebsd-cross.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/configure.ac	2024-06-07 09:17:50.608162031 -0700
-+++ b/configure.ac	2024-06-07 09:45:59.844518241 -0700
-@@ -554,6 +554,9 @@
- 	*-*-wasi)
- 	    ac_sys_system=WASI
- 	    ;;
-+	*-*-freebsd)
-+	    ac_sys_system=FreeBSD
-+	    ;;
- 	*)
- 		# for now, limit cross builds to known configurations
- 		MACHDEP="unknown"
-@@ -614,6 +617,9 @@
- 	wasm32-*-* | wasm64-*-*)
- 		_host_cpu=$host_cpu
- 		;;
-+	x86_64-*-freebsd)
-+		_host_cpu=x86_64
-+		;;
- 	*)
- 		# for now, limit cross builds to known configurations
- 		MACHDEP="unknown"
