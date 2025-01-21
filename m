From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llvmPackages.bolt: add hook
Date: Tue, 21 Jan 2025 06:09:01 +0000
Message-ID: <375435.patch.7ce253fab230@nixpkgs.nixlore.dev>
In-Reply-To: <375435@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435/commits/7ce253fab2302c3927a0c67febf662c6506989b5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/bolt/default.nix       |  8 ++++++++
 .../compilers/llvm/common/bolt/setup-hook.sh.in  | 16 ++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in

diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
index 716331738a51..b771080d48ac 100644
--- a/pkgs/development/compilers/llvm/common/bolt/default.nix
+++ b/pkgs/development/compilers/llvm/common/bolt/default.nix
@@ -16,6 +16,7 @@
   patches ? [ ],
   devExtraCmakeFlags ? [ ],
   fetchpatch,
+  replaceVars,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -83,6 +84,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p $dev/lib
     mv $out/lib/libLLVMBOLT*.a $dev/lib
+
+    mkdir -p $out/nix-support
+    cp $setupHook $out/nix-support/setup-hook
   '';
 
   outputs = [
@@ -90,6 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  setupHook = replaceVars ./setup-hook.sh.in {
+    readelf = lib.getExe' libllvm "llvm-readelf";
+  };
+
   meta = llvm_meta // {
     homepage = "https://github.com/llvm/llvm-project/tree/main/bolt";
     description = "LLVM post-link optimizer.";
diff --git a/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
new file mode 100644
index 000000000000..93fc04a80e12
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
@@ -0,0 +1,16 @@
+# shellcheck shell=bash
+
+boltFixupPhase() {
+  local i
+  while IFS= read -r -d $'\0' i; do
+    if ! isELF "$i"; then continue; fi
+    if ! @readelf@ --program-headers "$i" | grep -q LOAD; then continue; fi
+
+    llvm-bolt "$i" -o $(dirname "$i")/.bolt-$(basename "$i") "${boltFlags[@]-}"
+    mv $(dirname "$i")/.bolt-$(basename "$i") "$i"
+  done < <(find "$prefix" -type f -print0)
+}
+
+if [ -z "${dontUseBolt-}" ]; then
+    appendToVar preFixupPhases boltFixupPhase
+fi
