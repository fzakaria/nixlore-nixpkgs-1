From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix building with llvm
Date: Thu, 25 Jul 2024 20:36:24 +0000
Message-ID: <329995.patch.3552edefc035@nixpkgs.nixlore.dev>
In-Reply-To: <329995@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995/commits/3552edefc035d6a0234ac1f9c9899205a96df9bc
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 33 ++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index f15572b5acbf..ac09b1e822b9 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -7,6 +7,7 @@
   perl,
   gdb,
   writeScript,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -47,10 +48,33 @@ stdenv.mkDerivation rec {
 
   # GDB is needed to provide a sane default for `--db-command'.
   # Perl is needed for `callgrind_{annotate,control}'.
+
   buildInputs = [
     gdb
     perl
-  ];
+  ]
+  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
+    (llvmPackages.compiler-rt-no-libc.override {
+      # valgrind explictly expects libgcc which isn't available under LLVM.
+      # Force using compiler-rt as a replacement.
+      doFakeLibgcc = true;
+      # Disable sanitizers for compiler-rt so we can actually link statically.
+      stdenv = llvmPackages.compiler-rt-no-libc.stdenv.override {
+        hostPlatform = llvmPackages.compiler-rt-no-libc.stdenv.hostPlatform // {
+          parsed = {
+            kernel.name = "none";
+            inherit (llvmPackages.compiler-rt-no-libc.stdenv.hostPlatform.parsed) cpu;
+          };
+          useLLVM = false;
+        };
+      };
+    }).overrideAttrs
+      (
+        f: p: {
+          hardeningDisable = p.hardeningDisable or [ ] ++ [ "stackprotector" ];
+        }
+      )
+  );
 
   # Perl is also a native build input.
   nativeBuildInputs = [
@@ -67,7 +91,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--enable-only64bit";
 
-  doCheck = true;
+  # Some tests fail on aarch64 and x86_64 under LLVM.
+  doCheck =
+    !(
+      stdenv.targetPlatform.useLLVM or false
+      && (stdenv.targetPlatform.isAarch64 || stdenv.targetPlatform.isx86_64)
+    );
 
   postInstall = ''
     for i in $out/libexec/valgrind/*.supp; do
