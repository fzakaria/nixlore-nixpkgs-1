From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] darwin."10.13.6.xnu: Use --replace-fail
Date: Fri, 08 Dec 2023 22:31:23 +0000
Message-ID: <273016.patch.c4d18c25a486@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/c4d18c25a486cf2166e072aeacffb05e30b123b7
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/xnu/10.13.6.nix     | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index 342ada859c9b..d34532118933 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -19,32 +19,33 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
 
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
-      --replace '$BUILT_PRODUCTS_DIR/mig_hdr' '$BUILT_PRODUCTS_DIR'
+      --replace-fail "/usr/include" "/include" \
+      --replace-fail 'MIG=`' "# " \
+      --replace-fail 'MIGCC=`' "# " \
+      --replace-fail '$SRC/$mig' '-I$DSTROOT/include $SRC/$mig' \
+      --replace-fail '$SRC/servers/netname.defs' \
+                     '-I$DSTROOT/include $SRC/servers/netname.defs' \
+      --replace-fail '$BUILT_PRODUCTS_DIR/mig_hdr' '$BUILT_PRODUCTS_DIR'
 
     patchShebangs .
   '' + lib.optionalString stdenv.isAarch64 ''
@@ -52,7 +53,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
     # create an empty file to the header instead
     # this line becomes: echo "" > $@; echo --header ...
     substituteInPlace iokit/DriverKit/Makefile \
-      --replace '--def $<' '> $@; echo'
+      --replace-fail '--def $<' '> $@; echo'
   '';
 
   PLATFORM = "MacOSX";
