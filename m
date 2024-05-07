From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.dtc: fix build
Date: Tue, 07 May 2024 20:08:17 +0000
Message-ID: <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
In-Reply-To: <309929@nixpkgs.nixlore.dev>
References: <309929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309929/commits/13efe012c484484d48661ce3ad1862a718d1991c
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dtc/default.nix    |  2 +-
 .../development/compilers/dtc/fixstatic.patch | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/dtc/fixstatic.patch

diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
index 9548f8fe06f8..c06598b07553 100644
--- a/pkgs/development/compilers/dtc/default.nix
+++ b/pkgs/development/compilers/dtc/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git/patch/?id=3fbfdd08afd2a7a25b27433f6f5678c0fe694721";
       hash = "sha256-skK8m1s4xkK6x9AqzxiEK+1uMEmS27dBI1CdEXNFTfU=";
     })
-  ];
+  ] ++ (lib.optional stdenv.hostPlatform.isStatic ./fixstatic.patch);
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
diff --git a/pkgs/development/compilers/dtc/fixstatic.patch b/pkgs/development/compilers/dtc/fixstatic.patch
new file mode 100644
index 000000000000..0d5251cb02c1
--- /dev/null
+++ b/pkgs/development/compilers/dtc/fixstatic.patch
@@ -0,0 +1,30 @@
+diff -ur dtc-before/libfdt/meson.build dtc-after/libfdt/meson.build
+--- dtc-before/libfdt/meson.build	2024-05-07 15:58:14.070792700 -0300
++++ dtc-after/libfdt/meson.build	2024-05-07 15:58:46.543032425 -0300
+@@ -27,7 +27,7 @@
+ 
+ link_args += version_script
+ libfdt = library(
+-  'fdt', sources,
++  'fdt-so', sources,
+   version: '1.6.0',
+   link_args: link_args,
+   link_depends: 'version.lds',
+@@ -63,7 +63,7 @@
+ pkgconfig = import('pkgconfig')
+ 
+ pkgconfig.generate(
+-  libraries: libfdt,
++  libraries: link_with,
+   version: meson.project_version(),
+   filebase: 'libfdt',
+   name: 'libfdt',
+--- dtc-before/tests/run_tests.sh
++++ dtc-after/tests/run_tests.sh
+@@ -185,7 +185,7 @@ run_dtc_test () {
+ }
+ 
+ asm_to_so () {
+-    $CC -shared -o $1.test.so "$SRCDIR/data.S" $1.test.s
++    :
+ }
