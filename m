From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qmk: fixup avr CFLAGS for darwin
Date: Sat, 09 Dec 2023 00:51:29 +0000
Message-ID: <273047.patch.5ff47164fcf1@nixpkgs.nixlore.dev>
In-Reply-To: <273047@nixpkgs.nixlore.dev>
References: <273047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273047/commits/5ff47164fcf19889c849e4bdca8910f8b491edc2
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmk/default.nix          | 16 +++++++++--
 pkgs/tools/misc/qmk/setup-hook-darwin.sh | 34 ++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/qmk/setup-hook-darwin.sh

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index 42361d5e63cc..fa0177d86d8f 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , python3
 , fetchPypi
 , pkgsCross
@@ -9,8 +10,18 @@
 , gcc-arm-embedded
 , gnumake
 , teensy-loader-cli
+, makeSetupHook
 }:
 
+let
+  setupHookDarwin = makeSetupHook {
+    name = "darwin-avr-gcc-hook";
+    substitutions = {
+      darwinSuffixSalt = stdenv.cc.suffixSalt;
+      avrSuffixSalt = pkgsCross.avr.buildPackages.gcc8.suffixSalt;
+    };
+  } ./setup-hook-darwin.sh;
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "qmk";
   version = "1.1.2";
@@ -44,9 +55,10 @@ python3.pkgs.buildPythonApplication rec {
     gcc-arm-embedded
     gnumake
     pkgsCross.avr.buildPackages.binutils
-    pkgsCross.avr.buildPackages.binutils.bintools
     pkgsCross.avr.buildPackages.gcc8
     pkgsCross.avr.libcCross
+  ] ++ lib.optionals stdenv.isDarwin [
+    setupHookDarwin
   ];
 
   # no tests implemented
@@ -70,7 +82,7 @@ python3.pkgs.buildPythonApplication rec {
       - ... and many more!
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple babariviere ekleog ];
+    maintainers = with maintainers; [ bhipple babariviere ekleog emilytrau ];
     mainProgram = "qmk";
   };
 }
diff --git a/pkgs/tools/misc/qmk/setup-hook-darwin.sh b/pkgs/tools/misc/qmk/setup-hook-darwin.sh
new file mode 100644
index 000000000000..4c2c487c0cff
--- /dev/null
+++ b/pkgs/tools/misc/qmk/setup-hook-darwin.sh
@@ -0,0 +1,34 @@
+
+fixupCFlagsForDarwin() {
+    # Because it’s getting called from a Darwin stdenv, avr-gcc will pick up on
+    # Darwin-specific flags, and it will barf and die on -iframework in
+    # particular. Strip them out, so qmk can compile its test firmware.
+    cflagsFilter='s|-F[^ ]*||g;s|-iframework [^ ]*||g;s|-isystem [^ ]*||g;s|  *| |g'
+
+    # The `CoreFoundation` reference is added by `linkSystemCoreFoundationFramework` in the
+    # Apple SDK’s setup hook. Remove that because avr-gcc will fail due to file not found.
+    ldFlagsFilter='s|/nix/store/[^-]*-apple-framework-CoreFoundation[^ ]*||g'
+
+    # `cc-wrapper.sh`` supports getting flags from a system-specific salt. While it is currently a
+    # tuple, that’s not considered a stable interface, so the derivation will provide them.
+    export NIX_CFLAGS_COMPILE_@darwinSuffixSalt@=${NIX_CFLAGS_COMPILE-}
+    export NIX_LDFLAGS_@darwinSuffixSalt@=${NIX_LDFLAGS-}
+
+    echo removing @darwinSuffixSalt@-specific flags from NIX_CFLAGS_COMPILE for @avrSuffixSalt@
+    export NIX_CFLAGS_COMPILE_@avrSuffixSalt@+="$(sed "$cflagsFilter" <<< "$NIX_CFLAGS_COMPILE")"
+    echo removing @darwinSuffixSalt@-specific flags from NIX_LDFLAGS for @avrSuffixSalt@
+    export NIX_LDFLAGS_@avrSuffixSalt@+="$(sed "$ldFlagsFilter;$cflagsFilter" <<< "$NIX_LDFLAGS")"
+
+    # Make sure the global flags aren’t accidentally influencing the platform-specific flags.
+    export NIX_CFLAGS_COMPILE=""
+    export NIX_LDFLAGS=""
+}
+
+# This is pretty hacky, but this hook _must_ run after `linkSystemCoreFoundationFramework`.
+function runFixupCFlagsForDarwinLast() {
+    preConfigureHooks+=(fixupCFlagsForDarwin)
+}
+
+if [ -z "${dontFixupCFlagsForDarwin-}" ]; then
+    postUnpackHooks+=(runFixupCFlagsForDarwinLast)
+fi
