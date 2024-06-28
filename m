From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rustc,rustPlatform: adjust compiler and linker names to match and be recognizable by rust
Date: Fri, 28 Jun 2024 13:54:17 +0000
Message-ID: <323161.patch.b843ef10197f@nixpkgs.nixlore.dev>
In-Reply-To: <323161@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161/commits/b843ef10197f43397a529b9d25e9631040e28699
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc infers the linker flavor from the name of the linker, but refuses to recognize "cc" as anything.
The reasons for this are not well documented, but are hinted at in a comment:
https://github.com/rust-lang/rust/blob/18deb53874ac4701ba10ebc016cb8cde7a049b82/compiler/rustc_codegen_ssa/src/back/link.rs#L1392-L1397
In short, "cc" could be (or at least historically could have been) anything, and there's no way to know what flags to pass to it.

This is a problem because nixpkgs insists to on overriding CARG_TARGET_…_LINKER to gcc or clang always,
but rustc defaults to expecting ldd directly (not wrapped in a compiler) for some targets (e.g. wasi).
Since rustc did not detec this override changing the flaver, linking has so far been broken for these targets.

Adjusting rustc itself is not absolutely necessary, but a matter of sanity.
---
 pkgs/build-support/rust/lib/default.nix   | 17 +++++++++++------
 pkgs/development/compilers/rust/rustc.nix |  4 ++--
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index c23f779bfe5d..bbd01721ad5e 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -14,18 +14,23 @@ rec {
   # passed on a build=x86_64/host=aarch64 compilation.
   envVars = let
 
-    ccForBuild = "${pkgsBuildHost.stdenv.cc}/bin/${pkgsBuildHost.stdenv.cc.targetPrefix}cc";
-    cxxForBuild = "${pkgsBuildHost.stdenv.cc}/bin/${pkgsBuildHost.stdenv.cc.targetPrefix}c++";
+    # should match pkgs/development/compilers/rust/rustc.nix
+    prefixForStdenv = stdenv: "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}";
+    ccForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang" else "gcc"}";
+    cxxForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang++" else "g++"}";
 
-    ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
+    ccForBuild = ccForStdenv pkgsBuildHost.stdenv;
+    cxxForBuild = cxxForStdenv pkgsBuildHost.stdenv;
+
+    ccForHost = ccForStdenv stdenv;
+    cxxForHost = cxxForStdenv stdenv;
 
     # Unfortunately we must use the dangerous `pkgsTargetTarget` here
     # because hooks are artificially phase-shifted one slot earlier
     # (they go in nativeBuildInputs, so the hostPlatform looks like
     # a targetPlatform to them).
-    ccForTarget = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc";
-    cxxForTarget = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}c++";
+    ccForTarget = ccForStdenv pkgsTargetTarget.stdenv;
+    cxxForTarget = cxxForStdenv pkgsTargetTarget.stdenv;
 
     rustBuildPlatform = stdenv.buildPlatform.rust.rustcTarget;
     rustBuildPlatformSpec = stdenv.buildPlatform.rust.rustcTargetSpec;
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 7b6781a620cf..a84698614e5c 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -84,8 +84,8 @@ in stdenv.mkDerivation (finalAttrs: {
   # Reference: https://github.com/rust-lang/rust/blob/master/src/bootstrap/configure.py
   configureFlags = let
     prefixForStdenv = stdenv: "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}";
-    ccPrefixForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang" else "cc"}";
-    cxxPrefixForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang++" else "c++"}";
+    ccPrefixForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang" else "gcc"}";
+    cxxPrefixForStdenv = stdenv: "${prefixForStdenv stdenv}${if (stdenv.cc.isClang or false) then "clang++" else "g++"}";
     setBuild  = "--set=target.${stdenv.buildPlatform.rust.rustcTarget}";
     setHost   = "--set=target.${stdenv.hostPlatform.rust.rustcTarget}";
     setTarget = "--set=target.${stdenv.targetPlatform.rust.rustcTarget}";
