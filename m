From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hare: hardcode qbe and hare
Date: Fri, 10 May 2024 21:54:19 +0000
Message-ID: <310688.patch.97ad1168be63@nixpkgs.nixlore.dev>
In-Reply-To: <310688@nixpkgs.nixlore.dev>
References: <310688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310688/commits/97ad1168be635853d6934cafdd58c0870fcf5c48
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcode qbe and harec to avoid the overhead of wrapping hare with a
bash script.

By doing that, we also had to change how `makeFlags` were defined: Now
only part of the `<ARCH>_<TOOL>` make variables are conditioned to the
enableCrossCompilation. The ones belonging to the target platform are
passed unconditionally.
---
 .../ha/hare/003-hardcode-qbe-and-harec.patch  | 24 ++++++
 pkgs/by-name/ha/hare/package.nix              | 78 +++++++++----------
 2 files changed, 59 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch

diff --git a/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch b/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch
new file mode 100644
index 000000000000..808d75aeb185
--- /dev/null
+++ b/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch
@@ -0,0 +1,24 @@
+diff --git a/cmd/hare/build.ha b/cmd/hare/build.ha
+index b2ac6518..417b46c6 100644
+--- a/cmd/hare/build.ha
++++ b/cmd/hare/build.ha
+@@ -37,7 +37,7 @@ fn build(name: str, cmd: *getopt::command) (void | error) = {
+ 		case let ncpu: size =>
+ 			yield ncpu;
+ 		},
+-		version = build::get_version(os::tryenv("HAREC", "harec"))?,
++		version = build::get_version(os::tryenv("HAREC", "@harec@"))?,
+ 		arch = arch.qbe_name,
+ 		platform = build::get_platform(os::sysname())?,
+ 		...
+@@ -145,8 +145,8 @@ fn build(name: str, cmd: *getopt::command) (void | error) = {
+ 	set_arch_tags(&ctx.ctx.tags, arch);
+ 
+ 	ctx.cmds = ["",
+-		os::tryenv("HAREC", "harec"),
+-		os::tryenv("QBE", "qbe"),
++		os::tryenv("HAREC", "@harec@"),
++		os::tryenv("QBE", "@qbe@"),
+ 		os::tryenv("AS", arch.as_cmd),
+ 		os::tryenv("LD", arch.ld_cmd),
+ 	];
diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 7d70d756fea6..3e6bfa988f31 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  binutils-unwrapped,
   harec,
-  makeWrapper,
   qbe,
   gitUpdater,
   scdoc,
@@ -34,15 +32,14 @@ assert
   '';
 
 let
-  arch = stdenv.hostPlatform.uname.processor;
+  inherit (stdenv.targetPlatform.uname) system processor;
   qbePlatform =
     {
       x86_64 = "amd64_sysv";
       aarch64 = "arm64";
       riscv64 = "rv64";
     }
-    .${arch};
-  platform = lib.toLower stdenv.hostPlatform.uname.system;
+    .${processor};
   embeddedOnBinaryTools =
     let
       genPaths =
@@ -64,6 +61,17 @@ let
       aarch64PkgsCrossToolchain
       riscv64PkgsCrossToolchain
     ];
+  crossCompMakeFlags = builtins.filter (x: !(lib.hasPrefix (lib.toUpper processor) x)) [
+    "RISCV64_AS=${embeddedOnBinaryTools.riscv64.as}"
+    "RISCV64_CC=${embeddedOnBinaryTools.riscv64.cc}"
+    "RISCV64_LD=${embeddedOnBinaryTools.riscv64.ld}"
+    "AARCH64_AS=${embeddedOnBinaryTools.aarch64.as}"
+    "AARCH64_CC=${embeddedOnBinaryTools.aarch64.cc}"
+    "AARCH64_LD=${embeddedOnBinaryTools.aarch64.ld}"
+    "X86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
+    "X86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
+    "X86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
+  ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare";
@@ -95,6 +103,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't build haredoc since it uses the build `hare` bin, which breaks
     # cross-compilation.
     ./002-dont-build-haredoc.patch
+    # Hardcode harec and qbe
+    (substituteAll {
+      src = ./003-hardcode-qbe-and-harec.patch;
+      harec = lib.getExe harec;
+      qbe = lib.getExe qbe;
+    })
     # Display toolchains when using `hare version -v`.
     (fetchpatch {
       url = "https://git.sr.ht/~sircmpwn/hare/commit/e35f2284774436f422e06f0e8d290b173ced1677.patch";
@@ -104,42 +118,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     harec
-    makeWrapper
     qbe
     scdoc
   ];
 
   buildInputs = [
-    binutils-unwrapped
     harec
     qbe
     tzdata
   ];
 
-  makeFlags =
-    [
-      "HARECACHE=.harecache"
-      "PREFIX=${builtins.placeholder "out"}"
-      "ARCH=${arch}"
-      "VERSION=${finalAttrs.version}-nixpkgs"
-      "QBEFLAGS=-t${qbePlatform}"
-      "AS=${stdenv.cc.targetPrefix}as"
-      "LD=${stdenv.cc.targetPrefix}ld"
-      # Strip the variable of an empty $(SRCDIR)/hare/third-party, since nix does
-      # not follow the FHS.
-      "HAREPATH=$(SRCDIR)/hare/stdlib"
-    ]
-    ++ lib.optionals enableCrossCompilation [
-      "RISCV64_AS=${embeddedOnBinaryTools.riscv64.as}"
-      "RISCV64_CC=${embeddedOnBinaryTools.riscv64.cc}"
-      "RISCV64_LD=${embeddedOnBinaryTools.riscv64.ld}"
-      "AARCH64_AS=${embeddedOnBinaryTools.aarch64.as}"
-      "AARCH64_CC=${embeddedOnBinaryTools.aarch64.cc}"
-      "AARCH64_LD=${embeddedOnBinaryTools.aarch64.ld}"
-      "X86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
-      "X86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
-      "X86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
-    ];
+  makeFlags = [
+    "HARECACHE=.harecache"
+    "PREFIX=${builtins.placeholder "out"}"
+    "ARCH=${processor}"
+    "VERSION=${finalAttrs.version}-nixpkgs"
+    "QBEFLAGS=-t${qbePlatform}"
+    "AS=${stdenv.cc.targetPrefix}as"
+    "LD=${stdenv.cc.targetPrefix}ld"
+    "${lib.toUpper processor}_AS=${embeddedOnBinaryTools.${processor}.as}"
+    "${lib.toUpper processor}_CC=${embeddedOnBinaryTools.${processor}.cc}"
+    "${lib.toUpper processor}_LD=${embeddedOnBinaryTools.${processor}.ld}"
+    # Strip the variable of an empty $(SRCDIR)/hare/third-party, since nix does
+    # not follow the FHS.
+    "HAREPATH=$(SRCDIR)/hare/stdlib"
+  ] ++ lib.optionals enableCrossCompilation crossCompMakeFlags;
 
   enableParallelBuilding = true;
 
@@ -151,18 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   postConfigure = ''
-    ln -s configs/${platform}.mk config.mk
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/hare \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          binutils-unwrapped
-          harec
-          qbe
-        ]
-      }
+    ln -s configs/${lib.toLower system}.mk config.mk
   '';
 
   setupHook = ./setup-hook.sh;
