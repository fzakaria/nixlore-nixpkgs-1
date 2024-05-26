From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: Enable profiler on more platforms
Date: Sun, 26 May 2024 11:50:22 +0000
Message-ID: <314832.patch.07695c01e895@nixpkgs.nixlore.dev>
In-Reply-To: <314832@nixpkgs.nixlore.dev>
References: <314832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314832/commits/07695c01e8959d15ad351e794de9e54339e8ea11
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources for the conditionals
https://www.github.com/rust-lang/rust/blob/master/src/ci/github-actions/jobs.yml
https://www.github.com/rust-lang/rust/blob/5fe554350208b72cb8b66ce39bf0b92b1bba6edd/src/ci/docker/host-x86_64/dist-x86_64-freebsd/Dockerfile#L41
https://www.github.com/search?q=repo%3Arust-lang%2Frust%20%2Fenable-profiler%2F&type=code

MinGW excluded because there's an open pr to rust to remove it's
`enable-profiler` in `jobs.yml` https://www.github.com/rust-lang/rust/pull/122613/files
---
 pkgs/development/compilers/rust/rustc.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 1b8a3dbfba6b..d70d4cc068cb 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -156,7 +156,12 @@ in stdenv.mkDerivation (finalAttrs: {
     # Since fastCross only builds std, it doesn't make sense (and
     # doesn't work) to build a linker.
     "--disable-llvm-bitcode-linker"
-  ] ++ optionals (stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.useLLVM or false)) [
+  ] ++ optionals (stdenv.targetPlatform.isLinux || stdenv.targetPlatform.isDarwin || stdenv.targetPlatform.isAndroid || stdenv.targetPlatform.isFreeBSD || (stdenv.targetPlatform.isWindows && !stdenv.targetPlatform.isMinGW) && !(stdenv.targetPlatform.useLLVM or false)) [
+    # Sources for the conditions
+    # https://github.com/rust-lang/rust/blob/master/src/ci/github-actions/jobs.yml
+    # https://github.com/search?q=repo%3Arust-lang%2Frust%20%2Fenable-profiler%2F&type=code
+    # MinGW excluded because there's an open pr to rust to remove it's
+    # `enable-profiler` in `jobs.yml` https://github.com/rust-lang/rust/pull/122613/files
     "--enable-profiler" # build libprofiler_builtins
   ] ++ optionals stdenv.buildPlatform.isMusl [
     "${setBuild}.musl-root=${pkgsBuildBuild.targetPackages.stdenv.cc.libc}"
