From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildBazelPackage: unify bazel binary across deps and build derivations
Date: Sun, 16 Mar 2025 20:04:19 +0000
Message-ID: <390472.patch.33e99896581f@nixpkgs.nixlore.dev>
In-Reply-To: <390472@nixpkgs.nixlore.dev>
References: <390472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390472/commits/33e99896581f05a511da31bf24271f197f02ebc4
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the deps and build derivations used different bazel builds: one vanilla and one with an override for enableNixHacks. This change unifies them to use the enableNixHacks override version in both.
---
 .../build-bazel-package/default.nix              | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index becda0c2867b..274ab4e99e4a 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -66,12 +66,16 @@ let
   };
   fBuildAttrs = fArgs // buildAttrs;
   fFetchAttrs = fArgs // removeAttrs fetchAttrs [ "hash" "sha256" ];
+  # Only reference bazel' from this point forward so that we only depend on a 
+  # single bazel derivation.
+  bazel' = bazel.override { enableNixHacks = true; };
+  bazelName = bazel'.name;
   bazelCmd = { cmd, additionalFlags, targets, targetRunFlags ? [ ] }:
     lib.optionalString (targets != [ ]) ''
       # See footnote called [USER and BAZEL_USE_CPP_ONLY_TOOLCHAIN variables]
       BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
       USER=homeless-shelter \
-      bazel \
+      ${lib.getExe bazel'} \
         --batch \
         --output_base="$bazelOut" \
         --output_user_root="$bazelUserRoot" \
@@ -116,7 +120,7 @@ stdenv.mkDerivation (fBuildAttrs // {
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ fFetchAttrs.impureEnvVars or [];
 
-    nativeBuildInputs = fFetchAttrs.nativeBuildInputs or [] ++ [ bazel ];
+    nativeBuildInputs = fFetchAttrs.nativeBuildInputs or [];
 
     preHook = fFetchAttrs.preHook or "" + ''
       export bazelOut="$(echo ''${NIX_BUILD_TOP}/output | sed -e 's,//,/,g')"
@@ -194,7 +198,7 @@ stdenv.mkDerivation (fBuildAttrs // {
     '' + ''
       done
 
-      echo '${bazel.name}' > $bazelOut/external/.nix-bazel-version
+      echo '${bazelName}' > $bazelOut/external/.nix-bazel-version
 
       (cd $bazelOut/ && tar czf $out --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner external/)
 
@@ -210,7 +214,7 @@ stdenv.mkDerivation (fBuildAttrs // {
     ;
   });
 
-  nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [] ++ [ (bazel.override { enableNixHacks = true; }) ];
+  nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [];
 
   preHook = fBuildAttrs.preHook or "" + ''
     export bazelOut="$NIX_BUILD_TOP/output"
@@ -223,10 +227,10 @@ stdenv.mkDerivation (fBuildAttrs // {
 
     (cd $bazelOut && tar xfz $deps)
 
-    test "${bazel.name}" = "$(<$bazelOut/external/.nix-bazel-version)" || {
+    test "${bazelName}" = "$(<$bazelOut/external/.nix-bazel-version)" || {
       echo "fixed output derivation was built for a different bazel version" >&2
       echo "     got: $(<$bazelOut/external/.nix-bazel-version)" >&2
-      echo "expected: ${bazel.name}" >&2
+      echo "expected: ${bazelName}" >&2
       exit 1
     }
 
