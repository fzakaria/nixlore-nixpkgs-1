From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey: specify rust target
Date: Fri, 10 Nov 2023 01:10:35 +0000
Message-ID: <266560.patch.0c9df2b28e4d@nixpkgs.nixlore.dev>
In-Reply-To: <266560@nixpkgs.nixlore.dev>
References: <266560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266560/commits/0c9df2b28e4d20b91b54b7ee7c6bd133034b7f3f
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases the logic for mapping autoconf targets to rustc targets in spidermonkey's configure scripts fails. Simply tell it what rustc target to use since we already know.

Fixes pkgsMusl.spidermonkey
---
 .../interpreters/spidermonkey/common.nix      |  4 ++++
 .../spidermonkey/fixed-rust-target.patch      | 23 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/interpreters/spidermonkey/fixed-rust-target.patch

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index ff9bb39e0a29..aaa4585bd1db 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -14,6 +14,7 @@
 , pkg-config
 , python3
 , python39
+, rust
 , rustc
 , which
 , zip
@@ -71,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       url = "https://src.fedoraproject.org/rpms/mozjs91/raw/rawhide/f/0001-Python-Build-Use-r-instead-of-rU-file-read-modes.patch";
       hash = "sha256-WgDIBidB9XNQ/+HacK7jxWnjOF8PEUt5eB0+Aubtl48=";
     })
+  ] ++ [
+    ./fixed-rust-target.patch
   ];
 
   nativeBuildInputs = [
@@ -131,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     "--host=${stdenv.buildPlatform.config}"
     "--target=${stdenv.hostPlatform.config}"
   ];
+  RUST_TARGET = rust.lib.toRustTarget stdenv.hostPlatform;
 
   # mkDerivation by default appends --build/--host to configureFlags when cross compiling
   # These defaults are bogus for Spidermonkey - avoid passing them by providing an empty list
diff --git a/pkgs/development/interpreters/spidermonkey/fixed-rust-target.patch b/pkgs/development/interpreters/spidermonkey/fixed-rust-target.patch
new file mode 100644
index 000000000000..e80b7d983cf8
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/fixed-rust-target.patch
@@ -0,0 +1,23 @@
+diff --git a/build/moz.configure/rust.configure b/build/moz.configure/rust.configure
+index cd77d72b..0c03cab7 100644
+--- a/build/moz.configure/rust.configure
++++ b/build/moz.configure/rust.configure
+@@ -261,7 +261,7 @@ def rust_supported_targets(rustc):
+         data.setdefault(key, []).append(namespace(rust_target=t, target=info))
+     return data
+ 
+-
++@imports("os")
+ def detect_rustc_target(
+     host_or_target, compiler_info, arm_target, rust_supported_targets
+ ):
+@@ -383,7 +383,7 @@ def detect_rustc_target(
+ 
+         return None
+ 
+-    rustc_target = find_candidate(candidates)
++    rustc_target = os.environ["RUST_TARGET"]
+ 
+     if rustc_target is None:
+         die("Don't know how to translate {} for rustc".format(host_or_target.alias))
+
