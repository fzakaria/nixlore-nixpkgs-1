From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strace: set enableParallelBuilding = true
Date: Mon, 30 Sep 2024 08:01:49 +0000
Message-ID: <345454.patch.5716ba9dc860@nixpkgs.nixlore.dev>
In-Reply-To: <345454@nixpkgs.nixlore.dev>
References: <345454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345454/commits/5716ba9dc860b45a8e7b1bcfe2f6e3cb71f198d5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the build time from 55s to 25s on my modern 16-core machine.

The main motivation for this step is that I apply a custom patch onto
strace in my NixOS configuration and the build time is longer than necessary.
The debian package definition shows [0] that strace can be reliably build using
multiple makefile jobs.

[0] https://github.com/strace/strace/commit/0c56f62207d81713f9ce7705e865b75f921e6a1b

(cherry picked from commit dfcde7121636fe8bd7f03fff31d9119d4bfbb5a8)
---
 pkgs/development/tools/misc/strace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index 56fd222f989f..032938bf58e2 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ perl ];
 
+  enableParallelBuilding = true;
+
   # libunwind for -k.
   # On RISC-V platforms, LLVM's libunwind implementation is unsupported by strace.
   # The build will silently fall back and -k will not work on RISC-V.
