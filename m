From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] darwin."10.13.6".xnu: Implement missing availability platform
Date: Fri, 08 Dec 2023 22:33:44 +0000
Message-ID: <273017.patch.b70d460b3701@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/b70d460b3701c57d62590c2015b178cc1f8b524d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bridgeos(x)` platform function isn't defined in Apple's XNU but it
is used in Security, so we implement it here.
---
 ...lement-missing-availability-platform.patch | 24 +++++++++++++
 .../apple-source-releases/xnu/10.13.6.nix     | 36 ++++++++++---------
 2 files changed, 44 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch b/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch
new file mode 100644
index 000000000000..da23f5c8f1a5
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch
@@ -0,0 +1,24 @@
+From 0fdd7beac9dd2f47e5c8b4aa555f97c532c6e6ed Mon Sep 17 00:00:00 2001
+From: toonn <toonn@toonn.io>
+Date: Mon, 23 Aug 2021 13:55:48 +0200
+Subject: [PATCH 2/2] Implement missing availability platform
+
+---
+ EXTERNAL_HEADERS/AvailabilityInternal.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/EXTERNAL_HEADERS/AvailabilityInternal.h b/EXTERNAL_HEADERS/AvailabilityInternal.h
+index 8663cae..3c27779 100644
+--- a/EXTERNAL_HEADERS/AvailabilityInternal.h
++++ b/EXTERNAL_HEADERS/AvailabilityInternal.h
+@@ -23459,6 +23459,7 @@
+ #define __API_AVAILABLE_PLATFORM_ios(x) ios,introduced=x
+ #define __API_AVAILABLE_PLATFORM_watchos(x) watchos,introduced=x
+ #define __API_AVAILABLE_PLATFORM_tvos(x) tvos,introduced=x
++#define __API_AVAILABLE_PLATFORM_bridgeos(x) bridgeos,introduced=x
+ 
+ #define __API_A(x) __attribute__((availability(__API_AVAILABLE_PLATFORM_##x)))
+ #define __API_AVAILABLE1(x) __API_A(x)
+-- 
+2.17.2 (Apple Git-113)
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index 576d2864f10e..a78b89cc630b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -12,36 +12,40 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
 
   nativeBuildInputs = [ bootstrap_cmds bison flex gnum4 unifdef perl python3 ];
 
-  patches = lib.optionals stdenv.isx86_64 [ ./python3.patch ];
+  patches = lib.optionals stdenv.isx86_64 [
+    ./python3.patch
+    ./0001-Implement-missing-availability-platform.patch
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "/bin/" "" \
-      --replace "MAKEJOBS := " '# MAKEJOBS := '
+      --replace-fail "/bin/" "" \
+      --replace-fail "MAKEJOBS := " '# MAKEJOBS := '
 
     substituteInPlace makedefs/MakeInc.cmd \
-      --replace "/usr/bin/" "" \
-      --replace "/bin/" ""
+      --replace-fail "/usr/bin/" "" \
+      --replace-fail "/bin/" ""
 
     substituteInPlace makedefs/MakeInc.def \
-      --replace "-c -S -m" "-c -m"
+      --replace-fail "-c -S -m" "-c -m"
 
     substituteInPlace makedefs/MakeInc.top \
-      --replace "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
+      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
 
     substituteInPlace libkern/kxld/Makefile \
-      --replace "-Werror " ""
+      --replace-fail "-Werror " ""
 
     substituteInPlace SETUP/kextsymboltool/Makefile \
-      --replace "-lstdc++" "-lc++ -lc++abi"
+      --replace-fail "-lstdc++" "-lc++ -lc++abi"
 
     substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \
-      --replace "/usr/include" "/include" \
-      --replace 'MIG=`' "# " \
-      --replace 'MIGCC=`' "# " \
-      --replace '$SRC/$mig' '-I$DSTROOT/include $SRC/$mig' \
-      --replace '$SRC/servers/netname.defs' '-I$DSTROOT/include $SRC/servers/netname.defs' \
-      --replace '$BUILT_PRODUCTS_DIR/mig_hdr' '$BUILT_PRODUCTS_DIR' \
+      --replace-fail "/usr/include" "/include" \
+      --replace-fail 'MIG=`' "# " \
+      --replace-fail 'MIGCC=`' "# " \
+      --replace-fail '$SRC/$mig' '-I$DSTROOT/include $SRC/$mig' \
+      --replace-fail '$SRC/servers/netname.defs' \
+                     '-I$DSTROOT/include $SRC/servers/netname.defs' \
+      --replace-fail '$BUILT_PRODUCTS_DIR/mig_hdr' '$BUILT_PRODUCTS_DIR' \
 
     patchShebangs .
   '' + lib.optionalString stdenv.isAarch64 ''
@@ -49,7 +53,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
     # create an empty file to the header instead
     # this line becomes: echo "" > $@; echo --header ...
     substituteInPlace iokit/DriverKit/Makefile \
-      --replace '--def $<' '> $@; echo'
+      --replace-fail '--def $<' '> $@; echo'
   '';
 
   PLATFORM = "MacOSX";
