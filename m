From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildBazelPackage: use same bazel for deps & build
Date: Thu, 05 Dec 2024 20:31:45 +0000
Message-ID: <362195.patch.6af3a2976f13@nixpkgs.nixlore.dev>
In-Reply-To: <362195@nixpkgs.nixlore.dev>
References: <362195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362195/commits/6af3a2976f13e42c4b909f5ff653714fde78a5a1
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should make more sense to use same `bazel` to produce & consume the deps.

Produced deps tarball seems to be currently the same if build
with or without `enableNixHacks`, at least have verified it for `fcitx5-mozc`.

Since we also start using `bazelForBuild.name` for version string it
will invalidate the deps, which sounds like a good thing to do on
`buildBazelPackage` changes. This will cause a rebuild but relatively
few packages are affected.
---
 pkgs/build-support/build-bazel-package/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index 1131f73a1836..a669806cde6d 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -65,6 +65,8 @@ let
   };
   fBuildAttrs = fArgs // buildAttrs;
   fFetchAttrs = fArgs // removeAttrs fetchAttrs [ "hash" "sha256" ];
+  # Use bazel with extra buildBazelPackage patches
+  bazelForBuild = bazel.override { enableNixHacks = true; };
   bazelCmd = { cmd, additionalFlags, targets, targetRunFlags ? [ ] }:
     lib.optionalString (targets != [ ]) ''
       # See footnote called [USER and BAZEL_USE_CPP_ONLY_TOOLCHAIN variables]
@@ -115,7 +117,7 @@ stdenv.mkDerivation (fBuildAttrs // {
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ fFetchAttrs.impureEnvVars or [];
 
-    nativeBuildInputs = fFetchAttrs.nativeBuildInputs or [] ++ [ bazel ];
+    nativeBuildInputs = fFetchAttrs.nativeBuildInputs or [] ++ [ bazelForBuild ];
 
     preHook = fFetchAttrs.preHook or "" + ''
       export bazelOut="$(echo ''${NIX_BUILD_TOP}/output | sed -e 's,//,/,g')"
@@ -187,7 +189,7 @@ stdenv.mkDerivation (fBuildAttrs // {
     '' + ''
       done
 
-      echo '${bazel.name}' > $bazelOut/external/.nix-bazel-version
+      echo '${bazelForBuild.name}' > $bazelOut/external/.nix-bazel-version
 
       (cd $bazelOut/ && tar czf $out --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner external/)
 
@@ -203,7 +205,7 @@ stdenv.mkDerivation (fBuildAttrs // {
     ;
   });
 
-  nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [] ++ [ (bazel.override { enableNixHacks = true; }) ];
+  nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [] ++ [ bazelForBuild ];
 
   preHook = fBuildAttrs.preHook or "" + ''
     export bazelOut="$NIX_BUILD_TOP/output"
@@ -216,10 +218,10 @@ stdenv.mkDerivation (fBuildAttrs // {
 
     (cd $bazelOut && tar xfz $deps)
 
-    test "${bazel.name}" = "$(<$bazelOut/external/.nix-bazel-version)" || {
+    test "${bazelForBuild.name}" = "$(<$bazelOut/external/.nix-bazel-version)" || {
       echo "fixed output derivation was built for a different bazel version" >&2
       echo "     got: $(<$bazelOut/external/.nix-bazel-version)" >&2
-      echo "expected: ${bazel.name}" >&2
+      echo "expected: ${bazelForBuild.name}" >&2
       exit 1
     }
 
