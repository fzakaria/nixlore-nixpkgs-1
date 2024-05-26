From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] gcc: set CFLAGS/CXXFLAGS/LDFLAGS for host platform
Date: Sun, 26 May 2024 19:09:41 +0000
Message-ID: <314920.patch.43bfbc9b272d@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/43bfbc9b272d87979ab5c973644bc0c905eb8f40
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered by accident when building without strip program that we
actually need these variables to avoid building GCC with debug
information (these variables default to `-g -O2`).

Note that GCC 5 has been removed from Nixpkgs in 20.03 release (see
nixos/doc/manual/release-notes/rl-2003.section.md).
---
 pkgs/development/compilers/gcc/common/builder.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 854f27bdd901..ba897d01a6c4 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -156,16 +156,15 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
             "NATIVE_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY"
 
             "LDFLAGS_FOR_BUILD=$EXTRA_LDFLAGS_FOR_BUILD"
-            #"LDFLAGS=$EXTRA_LDFLAGS"
+            "LDFLAGS=$EXTRA_LDFLAGS"
             "LDFLAGS_FOR_TARGET=$EXTRA_LDFLAGS_FOR_TARGET"
 
             "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
             "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
             "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
 
-            # It seems there is a bug in GCC 5
-            #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-            #"CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+            "CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+            "CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
 
             "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
             "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
