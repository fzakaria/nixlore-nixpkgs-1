From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib.systems.elaborate: ensure platforms warn when compared using `==`
Date: Fri, 07 Feb 2025 06:04:26 +0000
Message-ID: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005/commits/4eca30db7da1aca7b7e91793d54a72739b8a407c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `warnAboutPlatformEquals` to elaborated platforms.

This new attr prints a warning when evaluated. This is intended to
detect `==` comparison being used with platform attrsets.

This isn't perfect, because it is only evaluated if the `==` comparison
has not already short-circuited. E.g. if the attr-count is different or
some other difference has already been found before getting to the
`warnAboutPlatformEquals` attr.

Added a "backwards compatibility" item to the release notes.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/release-notes/rl-2505.section.md |  4 ++++
 lib/systems/default.nix              | 14 ++++++++++++--
 lib/tests/systems.nix                |  7 +++++--
 3 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 1f674ee460b6..f93e51ad78ec 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -41,6 +41,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Using `==` or `!=` to compare elaborated platform attrsets, such as `stdenv.hostPlatform` and `stdenv.buildPlatform`, is no longer supported and may produce a warning. In a future version, this warning will be replaced with an error. Instead, you should use the `canExecute`, `equals`, or `notEquals` functions included with platform attrsets or use `lib.systems.equals`.
+
+  - E.g. replace `hostPlatform == buildPlatform` with `buildPlatform.canExecute hostPlatform`.
+
 - `apptainer` and `singularity` deprecate the workaround of overriding `vendorHash` and related attributes via `<pkg>.override`,
   in favour of the unified overriding of the same group of attributes via `<pkg>.overrideAttrs`.
   The compatibility layer will be removed in future releases.
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index e765d3056727..1da7049b5c35 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -20,6 +20,15 @@ let
 
   inherit (lib.strings) toJSON;
 
+  # define this binding in the top-level let-block so that it only prints once
+  warnAboutPlatformEquals = lib.warn (lib.concatStringsSep " " [
+    "It seems that you're comparing platform attrsets using plain == equality,"
+    "which is not supported, and will result in an error soon."
+    "Use `--abort-on-warn --show-trace` to find the location of this warning."
+    "If equality (e.g. host == build) was used, try (build.canExecute host) or (build.equals host) instead."
+    "If equality was not used, you may avoid this warning by filtering out the `warnAboutPlatformEquals` attribute."
+  ]) null;
+
   doubles = import ./doubles.nix { inherit lib; };
   parse = import ./parse.nix { inherit lib; };
   inspect = import ./inspect.nix { inherit lib; };
@@ -43,9 +52,9 @@ let
   */
   equals =
     let
-      removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
+      removeUnwanted = filterAttrs (name: v: !(name == "warnAboutPlatformEquals" || isFunction v));
     in
-    a: b: removeFunctions a == removeFunctions b;
+    a: b: removeUnwanted a == removeUnwanted b;
 
   /**
     List of all Nix system doubles the nixpkgs flake will expose the package set
@@ -533,6 +542,7 @@ let
           };
         }
         // {
+          inherit warnAboutPlatformEquals;
           equals = equals final;
           notEquals = platform: !final.equals platform;
         };
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index c481d621400c..0bc62e9f478b 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -280,10 +280,13 @@ lib.runTests (
                 isCompatible = null;
               } ? ${platformAttrName};
           };
-
       })
+      # x86_64-linux is an arbitrary choice, just to get all the elaborated attrNames
       (
-        lib.systems.elaborate "x86_64-linux" # arbitrary choice, just to get all the elaborated attrNames
+        builtins.removeAttrs (lib.systems.elaborate "x86_64-linux") [
+          # Avoid the warning
+          "warnAboutPlatformEquals"
+        ]
       )
 
 )
