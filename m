From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: use llvm-readtapi instead of tapi
Date: Sat, 11 Jan 2025 00:36:42 +0000
Message-ID: <372801.patch.e30ba30304db@nixpkgs.nixlore.dev>
In-Reply-To: <372801@nixpkgs.nixlore.dev>
References: <372801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372801/commits/e30ba30304dbc49ec2e88e12840d0388c48dde48
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of LLVM provide `llvm-readtapi`, which is functionally
equivalent to `tapi` (with a slightly different CLI). Using it allows
the SDK to drop `libtapi` as a dependency.
---
 .../ap/apple-sdk/common/process-stubs.nix     | 20 ++++++++-----------
 pkgs/by-name/ap/apple-sdk/package.nix         |  7 +++++--
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
index 5a5cd345ec06..d562816c17bd 100644
--- a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
@@ -10,13 +10,13 @@ in
 {
   lib,
   jq,
-  libtapi,
+  llvm,
 }:
 
 self: super: {
   nativeBuildInputs = super.nativeBuildInputs or [ ] ++ [
     jq
-    libtapi
+    llvm
   ];
 
   buildPhase =
@@ -24,22 +24,18 @@ self: super: {
     + ''
       echo "Removing the following dylibs from the libSystem reexported libraries list: ${lib.escapeShellArg (lib.concatStringsSep ", " removedDylibs)}"
       for libSystem in libSystem.B.tbd libSystem.B_asan.tbd; do
-        tapi stubify --filetype=tbd-v5 usr/lib/$libSystem -o usr/lib/$libSystem # tbd-v5 is a JSON-based format.
-        jq --argjson libs ${lib.escapeShellArg (builtins.toJSON removedDylibs)} '
+        # tbd-v5 is a JSON-based format, which can be manipulated by `jq`.
+        llvm-readtapi --filetype=tbd-v5 usr/lib/$libSystem \
+        | jq --argjson libs ${lib.escapeShellArg (builtins.toJSON removedDylibs)} '
           if .libraries then
             .libraries[] |= select(.install_names[] | any([.] | inside($libs)) | not)
           else
             .
           end
           | .main_library.reexported_libraries[].names[] |= select([.] | inside($libs) | not)
-        ' usr/lib/$libSystem > usr/lib/$libSystem~
-        mv usr/lib/$libSystem~ usr/lib/$libSystem
+        ' > usr/lib/$libSystem~
+        # Convert libSystem back to tbd-v4 because not all tooling supports the JSON-based format yet.
+        llvm-readtapi -delete-input --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem
       done
-
-      # Rewrite the text-based stubs to v4 using `tapi`. This ensures a consistent format between SDK versions.
-      # tbd-v4 also drops certain elements that are no longer necessary (such as GUID lists).
-      find . -name '*.tbd' -type f \
-        -exec echo "Converting {} to tbd-v4" \; \
-        -exec tapi stubify --filetype=tbd-v4 {} -o {} \;
     '';
 }
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 779ed45260ec..b465e0e20894 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -18,6 +18,7 @@ in
   # Required by various phases
   callPackage,
   jq,
+  llvm,
 }:
 
 let
@@ -37,8 +38,10 @@ let
       (callPackage ./common/remove-disallowed-packages.nix { })
     ]
     # Only process stubs and convert them to tbd-v4 if jq is available. This can be made unconditional once
-    # the bootstrap tools have jq and libtapi.
-    ++ lib.optional (jq != null) (callPackage ./common/process-stubs.nix { })
+    # the bootstrap tools have jq and llvm-readtapi.
+    ++ lib.optional (jq != null && lib.getName llvm != "bootstrap-stage0-llvm") (
+      callPackage ./common/process-stubs.nix { }
+    )
     # Avoid infinite recursions by not propagating certain packages, so they can themselves build with the SDK.
     ++ lib.optionals (!enableBootstrap) [
       (callPackage ./common/propagate-inputs.nix { })
