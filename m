From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Mon, 24 Jun 2024 22:50:13 +0000
Message-ID: <318674.c2187553702@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2187553702
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold your stomachs

```patch
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -18,12 +18,29 @@
 # This only builds std for target and reuses the rustc from build.
 , fastCross
 , lndir
+, substituteAll
 , makeWrapper
 }:
 
 let
   inherit (lib) optionals optional optionalString concatStringsSep;
   inherit (darwin.apple_sdk.frameworks) Security;
+  clangRewrapped = stdenv.cc.override (old: rec {
+    stdenvNoCC = old.stdenvNoCC.override {
+      targetPlatform = old.stdenvNoCC.targetPlatform // {
+        parsed = {
+          cpu.name = "wasm32";
+          vendor.name = "unknown";
+          kernel.name = "unknown";
+          abi.name = "unknown";
+        };
+        config = "wasm32-unknown-unknown";
+      };
+    };
+    bintools = old.bintools.override {
+      inherit stdenvNoCC;
+    };
+  });
 in stdenv.mkDerivation (finalAttrs: {
   pname = "${targetPackages.stdenv.cc.targetPrefix}rustc";
   inherit version;
@@ -194,7 +211,12 @@ in stdenv.mkDerivation (finalAttrs: {
   # the rust build system complains that nix alters the checksums
   dontFixLibtool = true;
 
-  inherit patches;
+  patches = patches ++ [
+    (substituteAll {
+      src = ./wasm-clang-unwrapped.patch;
+      clangUnwrapped = clangRewrapped;
+    })
+  ];
 
   postPatch = ''
     patchShebangs src/etc
--- /dev/null
+++ b/pkgs/development/compilers/rust/wasm-clang-unwrapped.patch
@@ -0,0 +1,19 @@
+--- a/src/bootstrap/src/utils/cc_detect.rs        2024-06-23 14:29:18.395349230 +0100
++++ b/src/bootstrap/src/utils/cc_detect.rs    2024-06-23 14:35:42.303268205 +0100
+@@ -174,6 +174,14 @@
+             build.config.android_ndk.as_ref().map(|ndk| ndk_compiler(compiler, &target.triple, ndk))
+         }
+
++        t if t.starts_with("wasm") => {
++            let root = PathBuf::from("@clangUnwrapped@/bin");
++            match compiler {
++                Language::C => Some(root.join("wasm32-unknown-unknown-clang")),
++                Language::CPlusPlus => Some(root.join("wasm32-unknown-unknown-clang++")),
++            }
++        }
++
+         // The default gcc version from OpenBSD may be too old, try using egcc,
+         // which is a gcc version from ports, if this is the case.
+         t if t.contains("openbsd") => {
+
+
```

WFM macos 12 x86_64.

Obvs would need something slightly different for non-clang stdenvs - or maybe not because they don't appear to be broken and nobody seems to know why.
