From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zig.cc: add bintools
Date: Tue, 30 Jul 2024 04:39:16 +0000
Message-ID: <331011.patch.50e0d27a0ef6@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011/commits/50e0d27a0ef6cdfee6ade30c1a25583670271f13
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/cc.nix | 36 ++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
index 115a71ca4900..763cf6033e68 100644
--- a/pkgs/development/compilers/zig/cc.nix
+++ b/pkgs/development/compilers/zig/cc.nix
@@ -1,7 +1,9 @@
 {
   lib,
   wrapCCWith,
+  wrapBintoolsWith,
   makeWrapper,
+  stdenv,
   runCommand,
   stdenv,
   targetPackages,
@@ -21,7 +23,7 @@ wrapCCWith {
       }
       ''
         mkdir -p $out/bin
-        for tool in ar cc c++ objcopy; do
+        for tool in cc c++; do
           makeWrapper "$zig/bin/zig" "$out/bin/$tool" \
             --add-flags "$tool" \
             --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
@@ -31,6 +33,38 @@ wrapCCWith {
         mv $out/bin/cc $out/bin/clang
       '';
 
+  bintools =
+    let
+      targetPrefix = lib.optionalString (
+        stdenv.hostPlatform != stdenv.targetPlatform
+      ) "${stdenv.targetPlatform.config}-";
+    in
+    wrapBintoolsWith {
+      bintools =
+        runCommand "zig-bintools-${zig.version}"
+          {
+            pname = "zig-bintools";
+            inherit (zig) version meta;
+
+            nativeBuildInputs = [ makeWrapper ];
+
+            passthru = {
+              isZig = true;
+              inherit targetPrefix;
+            };
+
+            inherit zig;
+          }
+          ''
+            mkdir -p $out/bin
+            for tool in ar objcopy; do
+              makeWrapper "$zig/bin/zig" "$out/bin/${targetPrefix}-$tool" \
+                --add-flags "$tool" \
+                --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
+            done
+          '';
+    };
+
   nixSupport.cc-cflags =
     [
       "-target"
