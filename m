From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rustc: remove libgcc_s spoofing hack
Date: Wed, 05 Feb 2025 14:44:58 +0000
Message-ID: <379632.patch.e5e995264874@nixpkgs.nixlore.dev>
In-Reply-To: <379632@nixpkgs.nixlore.dev>
References: <379632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379632/commits/e5e9952648744d4717ad6503fe4633864d22ff3b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something that is not supported by upstream, no longer used in
other distributions like Gentoo (where it was originally sourced from),
doesn't fix issues with compilation at runtime, and only works around
the root problem of Rust wanting to use `libgcc_s` when it's not
available

Let's remove it
---
 pkgs/development/compilers/rust/rustc.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 4cf58de10f09..dada8ff4226c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -11,7 +11,6 @@
   llvmSharedForHost,
   llvmSharedForTarget,
   llvmPackages,
-  runCommandLocal,
   fetchurl,
   file,
   python3,
@@ -355,12 +354,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optional (!withBundledLLVM) llvmShared.lib
     ++ optionals (useLLVM && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD) [
       llvmPackages.libunwind
-      # Hack which is used upstream https://github.com/gentoo/gentoo/blob/master/dev-lang/rust/rust-1.78.0.ebuild#L284
-      (runCommandLocal "libunwind-libgcc" { } ''
-        mkdir -p $out/lib
-        ln -s ${llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so
-        ln -s ${llvmPackages.libunwind}/lib/libunwind.so $out/lib/libgcc_s.so.1
-      '')
     ];
 
   outputs = [
