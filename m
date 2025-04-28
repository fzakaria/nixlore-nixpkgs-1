From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfoInteractive: refactor XFAIL_TESTS
Date: Mon, 28 Apr 2025 06:22:22 +0000
Message-ID: <402446.patch.55960ebb5552@nixpkgs.nixlore.dev>
In-Reply-To: <402446@nixpkgs.nixlore.dev>
References: <402446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402446/commits/55960ebb55520f401bf957c847d2654ef286b085
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous code had to avoid a mass rebuild.  Clean it up.
---
 .../development/tools/misc/texinfo/common.nix | 43 +++++++++++--------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 3a6ba56ee304..b9f89f446094 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -67,10 +67,30 @@ stdenv.mkDerivation {
       patch -p1 -d gnulib < ${gnulib.passthru.longdouble-redirect-patch}
     '';
 
-  # ncurses is required to build `makedoc'
-  # this feature is introduced by the ./cross-tools-flags.patch
-  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
-  NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${getLib buildPackages.ncurses}/lib" else null;
+  env =
+    {
+      XFAIL_TESTS = toString (
+        optionals stdenv.hostPlatform.isMusl [
+          # musl does not support locales.
+          "different_languages_gen_master_menu.sh"
+          "test_scripts/formatting_documentlanguage_cmdline.sh"
+          "test_scripts/layout_formatting_fr_info.sh"
+          "test_scripts/layout_formatting_fr.sh"
+          "test_scripts/layout_formatting_fr_icons.sh"
+        ]
+        ++ optionals (!stdenv.hostPlatform.isMusl && versionOlder version "7") [
+          # Test is known to fail on various locales on texinfo-6.8:
+          #   https://lists.gnu.org/r/bug-texinfo/2021-07/msg00012.html
+          "test_scripts/layout_formatting_fr_icons.sh"
+        ]
+      );
+    }
+    // lib.optionalAttrs crossBuildTools {
+      # ncurses is required to build `makedoc'
+      # this feature is introduced by the ./cross-tools-flags.patch
+      NATIVE_TOOLS_CFLAGS = "-I${getDev buildPackages.ncurses}/include";
+      NATIVE_TOOLS_LDFLAGS = "-L${getLib buildPackages.ncurses}/lib";
+    };
 
   strictDeps = true;
   enableParallelBuilding = true;
@@ -118,21 +138,6 @@ stdenv.mkDerivation {
 
   doCheck = interactive && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
 
-  # musl does not support locales.
-  preCheck =
-    if interactive && stdenv.hostPlatform.isMusl then
-      ''
-        checkFlagsArray+=(XFAIL_TESTS="different_languages_gen_master_menu.sh test_scripts/formatting_documentlanguage_cmdline.sh test_scripts/layout_formatting_fr_info.sh test_scripts/layout_formatting_fr.sh test_scripts/layout_formatting_fr_icons.sh")
-      ''
-    else
-      null;
-
-  checkFlags = optionals (!stdenv.hostPlatform.isMusl && versionOlder version "7") [
-    # Test is known to fail on various locales on texinfo-6.8:
-    #   https://lists.gnu.org/r/bug-texinfo/2021-07/msg00012.html
-    "XFAIL_TESTS=test_scripts/layout_formatting_fr_icons.sh"
-  ];
-
   postFixup = optionalString crossBuildTools ''
     for f in "$out"/bin/{pod2texi,texi2any}; do
       substituteInPlace "$f" \
