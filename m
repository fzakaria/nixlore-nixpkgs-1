From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildBazelPackage: support `fetchAttrs.hash`
Date: Sun, 15 Sep 2024 10:32:05 +0000
Message-ID: <342037.patch.3fe6049bdf38@nixpkgs.nixlore.dev>
In-Reply-To: <342037@nixpkgs.nixlore.dev>
References: <342037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342037/commits/3fe6049bdf38dfe038cfab8848ba9febc58cf0a1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-bazel-package/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index 3ffff74f70e2..4783b0fbeb4b 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -47,6 +47,8 @@ args@{
 , ...
 }:
 
+assert lib.assertMsg (fetchAttrs ? hash != fetchAttrs ? sha256) "`fetchAttrs` must have exactly one of the `hash` and `sha256` attributes";
+
 let
   fArgs = removeAttrs args [ "buildAttrs" "fetchAttrs" "removeRulesCC" ] // {
     inherit
@@ -64,7 +66,14 @@ let
       ;
   };
   fBuildAttrs = fArgs // buildAttrs;
-  fFetchAttrs = fArgs // removeAttrs fetchAttrs [ "sha256" ];
+  fFetchAttrs = fArgs // removeAttrs fetchAttrs [ "hash" "sha256" ];
+  fHash = if fetchAttrs ? hash then {
+    outputHash = fetchAttrs.hash;
+    outputHashAlgo = null;
+  } else {
+    outputHash = fetchAttrs.sha256;
+    outputHashAlgo = "sha256";
+  };
   bazelCmd = { cmd, additionalFlags, targets, targetRunFlags ? [ ] }:
     lib.optionalString (targets != [ ]) ''
       # See footnote called [USER and BAZEL_USE_CPP_ONLY_TOOLCHAIN variables]
@@ -197,8 +206,7 @@ stdenv.mkDerivation (fBuildAttrs // {
     dontFixup = true;
     allowedRequisites = [];
 
-    outputHashAlgo = "sha256";
-    outputHash = fetchAttrs.sha256;
+    inherit (fHash) outputHash outputHashAlgo;
   });
 
   nativeBuildInputs = fBuildAttrs.nativeBuildInputs or [] ++ [ (bazel.override { enableNixHacks = true; }) ];
