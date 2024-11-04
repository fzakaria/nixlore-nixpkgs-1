From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Mon, 04 Nov 2024 10:09:12 +0000
Message-ID: <352298.c2454287171@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2454287171
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivation diff
``` diff
--- /tmp/a.json	2024-11-04 17:53:24.512231078 +0800
+++ /tmp/b.json	2024-11-04 17:53:10.748805508 +0800
@@ -1,5 +1,5 @@
 {
-  "/nix/store/yfrvnvc8myn2sbz20shl4mw0r5jm6g28-ghc-9.6.6.drv": {
+  "/nix/store/ksqflmb9gwslk9503wpkjk0b2wi6hbc6-ghc-9.6.6.drv": {
     "args": [
       "-e",
       "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
@@ -32,7 +32,7 @@
       "disallowedReferences": "/nix/store/m167dc498j2pb21nnrgmadfph7bk9180-ghc-binary-9.2.4",
       "doCheck": "",
       "doInstallCheck": "",
-      "doc": "/nix/store/bh8nqqfnls4ws2hwwxn5b0w0hcl8bs9w-ghc-9.6.6-doc",
+      "doc": "/nix/store/8xd2z24xbd1qsqf30xkfdsvnp7njdcqf-ghc-9.6.6-doc",
       "dontAddExtraLibs": "1",
       "dontStrip": "",
       "enableParallelBuilding": "1",
@@ -43,13 +43,13 @@
       "mesonFlags": "",
       "name": "ghc-9.6.6",
       "nativeBuildInputs": "/nix/store/7isk914abas0yr2cxgpsmyz2ihn8mf2n-perl-5.40.0 /nix/store/zi2ask1241f3a3888dybsljaav4rnzra-hadrian-9.6.6 /nix/store/3jmzqbmlczkj00ym2yygbrss3fkr2q48-alex-3.4.0.1 /nix/store/a6hd0b5aq6wyg89sz1arah66qcrgx5qg-happy-1.20.1.1 /nix/store/h9ll345c63m4ic1wxidqin1hddmrbvb7-hscolour-1.25 /nix/store/lkqaghqp1i4y268171sqxak1i2iz2nfl-autoconf-2.72 /nix/store/75msk7kfbc4pj297z8xyck0zjhybayqj-automake-1.16.5 /nix/store/kan0sc8ns3h9r8wp6q2c6hx0r2hv5ysf-gnum4-1.4.19 /nix/store/2djmffykchgm4q4j7ylv7xgkg441mp2j-python3-3.12.7 /nix/store/alwffgcv7hf1lb5nvlk2f6smbnggr4af-ghc-settings-edit-0.1.0 /nix/store/hisnblazif8adjrlq6g539b0d81z9z3l-auto-sign-darwin-binaries-hook /nix/store/0dj60gs9vgawh8h8fpf4fszij2av1q41-python3.12-sphinx-7.4.7",
-      "out": "/nix/store/csvxck318zb6jhjjwa76i5sffc5gwfjv-ghc-9.6.6",
+      "out": "/nix/store/vdx9vnxr4z1fnzx5ynijyc5jqyvbxppk-ghc-9.6.6",
       "outputs": "out doc",
       "patches": "",
       "pname": "ghc",
       "postInstall": "# leave bindist directory\npopd\n\nsettingsFile=\"$out/lib/ghc-9.6.6/lib/settings\"\n\n# Make the installed GHC use the host->target tools.\nghc-settings-edit \"$settingsFile\" \\\n  \"C compiler command\" \"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/cc\" \\\n  \"Haskell CPP command\" \"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/cc\" \\\n  \"C++ compiler command\" \"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/c++\" \\\n  \"ld command\" \"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ld\" \\\n  \"Merge objects command\" \"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ld\" \\\n  \"ar command\" \"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ar\" \\\n  \"ranlib command\" \"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib\"\nghc-settings-edit \"$settingsFile\" \\\n  \"otool command\" \"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/otool\" \\\n  \"install_name_tool command\" \"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/install_name_tool\"\n\n# Install the bash completion file.\ninstall -Dm 644 utils/completion/ghc.bash $out/share/bash-completion/completions/ghc\n",
       "postPatch": "patchShebangs --build .\n",
-      "preConfigure": "for env in $(env | grep '^TARGET_' | sed -E 's|\\+?=.*||'); do\n  export \"${env#TARGET_}=${!env}\"\ndone\n# No need for absolute paths since these tools only need to work during the build\nexport CC_STAGE0=\"$CC_FOR_BUILD\"\nexport LD_STAGE0=\"$LD_FOR_BUILD\"\nexport AR_STAGE0=\"$AR_FOR_BUILD\"\n\n# Stage0 (build->build) which builds stage 1\nexport GHC=\"/nix/store/m167dc498j2pb21nnrgmadfph7bk9180-ghc-binary-9.2.4/bin/ghc\"\n# GHC is a bit confused on its cross terminology, as these would normally be\n# the *host* tools.\nexport CC=\"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/cc\"\nexport CXX=\"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/c++\"\n# Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177\nexport LD=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ld\"\nexport AS=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/as\"\nexport AR=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ar\"\nexport NM=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/nm\"\nexport RANLIB=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib\"\nexport READELF=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/readelf\"\nexport STRIP=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/strip\"\nexport OBJDUMP=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/objdump\"\nexport OTOOL=\"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/otool\"\nexport INSTALL_NAME_TOOL=\"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/install_name_tool\"\nexport NIX_LDFLAGS+=\" -no_dtrace_dof\"\n\n# GHC tries the host xattr /usr/bin/xattr by default which fails since it expects python to be 2.7\nexport XATTR=/nix/store/z9awz7b4x5ym5c5sksf2nbgyf04if876-file_cmds-448.0.3-xattr/bin/xattr\nhadrianFlagsArray=(\n  \"-j$NIX_BUILD_CORES\"\n  \n)\n",
+      "preConfigure": "for env in $(env | grep '^TARGET_' | sed -E 's|\\+?=.*||'); do\n  export \"${env#TARGET_}=${!env}\"\ndone\n# No need for absolute paths since these tools only need to work during the build\nexport CC_STAGE0=\"$CC_FOR_BUILD\"\nexport LD_STAGE0=\"$LD_FOR_BUILD\"\nexport AR_STAGE0=\"$AR_FOR_BUILD\"\n\n# Stage0 (build->build) which builds stage 1\nexport GHC=\"/nix/store/m167dc498j2pb21nnrgmadfph7bk9180-ghc-binary-9.2.4/bin/ghc\"\n# GHC is a bit confused on its cross terminology, as these would normally be\n# the *host* tools.\nexport CC=\"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/cc\"\nexport CXX=\"/nix/store/700a0ayy1s1h7zg9dqiqy0xvmhfr26l6-clang-wrapper-16.0.6/bin/c++\"\n# Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177\nexport LD=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ld\"\nexport AS=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/as\"\nexport AR=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ar\"\nexport NM=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/nm\"\nexport RANLIB=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib\"\nexport READELF=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/readelf\"\nexport STRIP=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/strip\"\nexport OBJDUMP=\"/nix/store/vnkvxq7wqxg180awsv2rmira5pvc875p-cctools-binutils-darwin-wrapper-1010.6/bin/objdump\"\nexport OTOOL=\"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/otool\"\nexport INSTALL_NAME_TOOL=\"/nix/store/wli7d4k9sh4c6fwarw3afc5g5axwbjm8-cctools-binutils-darwin-1010.6/bin/install_name_tool\"\nexport NIX_LDFLAGS+=\" -no_dtrace_dof\"\n\n# GHC tries the host xattr /usr/bin/xattr by default which fails since it expects python to be 2.7\nexport XATTR=/nix/store/r87kqv68c32nfh8lnsahcz8hmsy6wnbp-file_cmds-448.0.3-xattr/bin/xattr\nhadrianFlagsArray=(\n  \"-j$NIX_BUILD_CORES\"\n  \n)\n",
       "preInstall": "pushd _build/bindist/*\n\nexport InstallNameToolCmd=$INSTALL_NAME_TOOL\nexport OtoolCmd=$OTOOL\n$configureScript $configureFlags \"${configureFlagsArray[@]}\"\n",
       "propagatedBuildInputs": "",
       "propagatedNativeBuildInputs": "",
@@ -74,12 +74,6 @@
           "out"
         ]
       },
-      "/nix/store/5bhpflsh4v55wnir77dll5x2znpp6w17-file_cmds-448.0.3.drv": {
-        "dynamicOutputs": {},
-        "outputs": [
-          "xattr"
-        ]
-      },
       "/nix/store/62sadwh9mwfgxmk6kx62yia20rd1j5w4-clang-wrapper-16.0.6.drv": {
         "dynamicOutputs": {},
         "outputs": [
@@ -210,6 +204,12 @@
         "outputs": [
           "out"
         ]
+      },
+      "/nix/store/zh57rrnv0ayvqg6fng59y8p6w57p5y0b-file_cmds-448.0.3.drv": {
+        "dynamicOutputs": {},
+        "outputs": [
+          "xattr"
+        ]
       }
     },
     "inputSrcs": [
@@ -218,10 +218,10 @@
     "name": "ghc-9.6.6",
     "outputs": {
       "doc": {
-        "path": "/nix/store/bh8nqqfnls4ws2hwwxn5b0w0hcl8bs9w-ghc-9.6.6-doc"
+        "path": "/nix/store/8xd2z24xbd1qsqf30xkfdsvnp7njdcqf-ghc-9.6.6-doc"
       },
       "out": {
-        "path": "/nix/store/csvxck318zb6jhjjwa76i5sffc5gwfjv-ghc-9.6.6"
+        "path": "/nix/store/vdx9vnxr4z1fnzx5ynijyc5jqyvbxppk-ghc-9.6.6"
       }
     },
     "system": "aarch64-darwin"

```
