From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: add patch to fix JIT support autodetection
Date: Sun, 24 Mar 2024 07:01:54 +0000
Message-ID: <298552.patch.47dbc9e12bbb@nixpkgs.nixlore.dev>
In-Reply-To: <298552@nixpkgs.nixlore.dev>
References: <298552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298552/commits/47dbc9e12bbb25833970d1f2bfa74108a954b251
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre2/default.nix        | 13 ++++++++++---
 .../pcre2/fix-jit-support-autodetection.patch       | 11 +++++++++++
 2 files changed, 21 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/pcre2/fix-jit-support-autodetection.patch

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 4d1c256e301b..057be9600aeb 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -4,15 +4,20 @@
 , withJitSealloc ? true
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pcre2";
   version = "10.43";
 
   src = fetchurl {
-    url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
+    url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${finalAttrs.version}/pcre2-${finalAttrs.version}.tar.bz2";
     hash = "sha256-4qU5hP8LB9/bWuRIa7ubIcyo598kNAlsyb8bcow1C8s=";
   };
 
+  patches = [
+    # Remove this patch when version > 10.43.
+   ./fix-jit-support-autodetection.patch
+  ];
+
   configureFlags = [
     "--enable-pcre2-16"
     "--enable-pcre2-32"
@@ -31,8 +36,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.pcre.org/";
     description = "Perl Compatible Regular Expressions";
+    changelog = "https://github.com/PCRE2Project/pcre2/blob/pcre2-${finalAttrs.version}/ChangeLog";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ttuegel ];
+    mainProgram = "pcre2grep";
     platforms = platforms.all;
     pkgConfigModules = [
       "libpcre2-posix"
@@ -41,4 +48,4 @@ stdenv.mkDerivation rec {
       "libpcre2-32"
     ];
   };
-}
+})
diff --git a/pkgs/development/libraries/pcre2/fix-jit-support-autodetection.patch b/pkgs/development/libraries/pcre2/fix-jit-support-autodetection.patch
new file mode 100644
index 000000000000..6f126dca9228
--- /dev/null
+++ b/pkgs/development/libraries/pcre2/fix-jit-support-autodetection.patch
@@ -0,0 +1,11 @@
+--- a/configure
++++ b/configure
+@@ -14325,6 +14325,6 @@
+ /* end confdefs.h.  */
+ 
+   #define SLJIT_CONFIG_AUTO 1
+-  #include "src/sljit/sljitConfigInternal.h"
++  #include "src/sljit/sljitConfigCPU.h"
+   #if (defined SLJIT_CONFIG_UNSUPPORTED && SLJIT_CONFIG_UNSUPPORTED)
+   #error unsupported
+Mark set
