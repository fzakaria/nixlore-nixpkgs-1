From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linux: avoid warnings by the clang wrapper
Date: Mon, 17 Mar 2025 10:34:54 +0000
Message-ID: <390631.patch.fbc5923fb30c@nixpkgs.nixlore.dev>
In-Reply-To: <390631@nixpkgs.nixlore.dev>
References: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631/commits/fbc5923fb30c7e1957a729f19f22968083fb473f
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get lots of these from the clang-wrapper:

  Warning: supplying the --target argument to a nix-wrapped compiler
  may not work correctly - cc-wrapper is currently not designed with
  multi-target compilers in mind. You may want to use an un-wrapped
  compiler instead.

Let's follow its advice.
---
 pkgs/os-specific/linux/kernel/generic.nix       | 6 +++++-
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 +++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5e894570c98a..77bebfa4a9e9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -179,7 +179,11 @@ let
       export HOSTLD=${buildPackages.stdenv.cc.bintools}/bin/${buildPackages.stdenv.cc.targetPrefix}ld
 
       # Absolute paths for tools avoid any PATH-clobbering issues.
-      export CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc
+      #
+      # We use the unwrapped clang, because the clang-wrapper doesn't like -target.
+      export CC=${if stdenv.cc.isClang
+                  then "${stdenv.cc.cc}/bin/clang"
+                  else "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"}
       export LD=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ld
       export AR=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ar
       export NM=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}nm
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 804b2893d6f1..0b590ad798dd 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -439,7 +439,9 @@ let
   # Absolute paths for compilers avoid any PATH-clobbering issues.
   commonMakeFlags = [
     "O=$(buildRoot)"
-    "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+    "CC=${if stdenv.cc.isClang
+                  then "${stdenv.cc.cc}/bin/clang"
+                  else "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"}"
     "LD=${if stdenv.isx86_64 && stdenv.cc.bintools.isLLVM
           then
             # The wrapper for ld.lld breaks linking the kernel. We use the unwrapped linker as workaround. See:
