From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.systems: introduce cc, bintools, cxxlib, unwinderlib, and rtlib attributes
Date: Fri, 13 Dec 2024 23:58:28 +0000
Message-ID: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057/commits/10ca9eac5035c4613283372eb648875f176b3f90
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix   | 15 +++++++
 lib/systems/toolchain.nix | 87 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+)
 create mode 100644 lib/systems/toolchain.nix

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 60fa5832efa9..d9681d565d0a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -26,6 +26,7 @@ let
   platforms = import ./platforms.nix { inherit lib; };
   examples = import ./examples.nix { inherit lib; };
   architectures = import ./architectures.nix { inherit lib; };
+  toolchain = import ./toolchain.nix { inherit lib; };
 
   /**
     Elaborated systems contain functions, which means that they don't satisfy
@@ -83,6 +84,15 @@ let
       # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
       rust = args.rust or args.rustc or { };
 
+      toolchainSet = {
+        cc = toolchain.chooseComponent "cc" final;
+        bintools = toolchain.chooseComponent "bintools" final;
+        cxxlib = toolchain.chooseComponent "cxxlib" final;
+        cxxrtlib = toolchain.chooseComponent "cxxrtlib" final;
+        unwindlib = toolchain.chooseComponent "unwindlib" final;
+        rtlib = toolchain.chooseComponent "rtlib" final;
+      };
+
       final = {
         # Prefer to parse `config` as it is strictly more informative.
         parsed = parse.mkSystemFromString (args.config or allArgs.system);
@@ -116,6 +126,8 @@ let
           throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
         # Derived meta-data
         useLLVM = final.isFreeBSD || final.isOpenBSD;
+        useArocc = false;
+        useZig = false;
 
         libc =
           if final.isDarwin then
@@ -413,6 +425,7 @@ let
       // mapAttrs (n: v: v final.parsed) inspect.predicates
       // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
       // args
+      // toolchainSet
       // {
         rust = rust // {
           # Once args.rustc.platform.target-family is deprecated and
@@ -569,6 +582,7 @@ let
     assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
       final.parsed.abi.assertions or [ ]
     );
+    assert toolchainSet == lib.mapAttrs (key: _: final.${key}) toolchainSet;
     final;
 
 in
@@ -585,6 +599,7 @@ in
     inspect
     parse
     platforms
+    toolchain
     systemToAttrs
     ;
 }
diff --git a/lib/systems/toolchain.nix b/lib/systems/toolchain.nix
new file mode 100644
index 000000000000..fdcf384fc3a2
--- /dev/null
+++ b/lib/systems/toolchain.nix
@@ -0,0 +1,87 @@
+{ lib }:
+let
+  inherit (lib)
+    isAttrs
+    ;
+
+  cc = {
+    llvm = "clang";
+    arocc = "arocc";
+    zig = "zig";
+    gnu = "gcc";
+    default = null;
+  };
+
+  bintools = {
+    llvm = "llvm";
+    gnu = "gnu";
+    default = null;
+  };
+
+  cxxlib = {
+    llvm = "libcxx";
+    gnu = "libstdcxx";
+    default = null;
+  };
+
+  cxxrtlib = {
+    llvm = "libcxxabi";
+    gnu = {
+      linux = "libsupcxx";
+      default = "libcxxrt";
+    };
+    default = null;
+  };
+
+  unwindlib = {
+    llvm = {
+      darwin = "libunwind-system";
+      default = "libunwind";
+    };
+    gnu = "libgcc";
+    default = null;
+  };
+
+  rtlib = {
+    llvm = "compiler-rt";
+    gnu = "libgcc";
+    default = null;
+  };
+
+  components = {
+    inherit
+      cc
+      bintools
+      cxxlib
+      cxxrtlib
+      unwindlib
+      rtlib
+      ;
+  };
+
+  getToolchain =
+    platform:
+    if platform.useLLVM || platform.useArocc || platform.useZig || platform.isDarwin then
+      "llvm"
+    else
+      # TODO: don't imply GNU when nothing else is specified.
+      # Return null once we allow toolchain attributes to be changed.
+      "gnu";
+
+  chooseComponent =
+    componentName: platform:
+    let
+      toolchain = getToolchain platform;
+
+      componentSet =
+        components."${componentName}"."${toolchain}" or components."${componentName}".default;
+    in
+    if isAttrs componentSet then
+      componentSet."${platform.parsed.kernel.name}" or componentSet.default
+    else
+      componentSet;
+in
+components
+// {
+  inherit chooseComponent;
+}
