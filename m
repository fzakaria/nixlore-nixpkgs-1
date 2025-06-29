From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] stdenv: pURL review suggestions - part 2
Date: Sun, 29 Jun 2025 21:54:44 +0000
Message-ID: <421125.patch.cadcde9f7f04@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/cadcde9f7f04c239c0e187903d524ae57afce569
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix                          | 8 ++++++--
 .../interpreters/python/mk-python-derivation.nix          | 8 ++++++--
 pkgs/development/ruby-modules/gem/default.nix             | 5 +++--
 3 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index a6d027c6bf06..2ed86cb759c7 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -424,8 +424,12 @@ lib.extendMkDerivation {
       meta = {
         # Add default meta information.
         platforms = go.meta.platforms or lib.platforms.all;
-        ${if (finalAttrs.src.meta.identifiers or null) != null then "identifiers" else null} =
-          finalAttrs.src.meta.identifiers;
+        identifiers = {
+          ${if (finalAttrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
+            finalAttrs.src.meta.identifiers.purl;
+          ${if (finalAttrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
+            finalAttrs.src.meta.identifiers.purls;
+        };
       }
       // meta;
     };
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 7450fc2b9bc3..fa0916fa5a6e 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -416,8 +416,12 @@ let
         # default to python's platforms
         platforms = python.meta.platforms;
         isBuildPythonPackage = python.meta.platforms;
-        ${if (attrs.src.meta.identifiers or null) != null then "identifiers" else null} =
-          attrs.src.meta.identifiers;
+        identifiers = {
+          ${if (finalAttrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
+            finalAttrs.src.meta.identifiers.purl;
+          ${if (finalAttrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
+            finalAttrs.src.meta.identifiers.purls;
+        };
       }
       // meta;
     }
diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 80ad8fa48413..8da6bd0d9f0c 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -306,9 +306,10 @@ lib.makeOverridable (
         # default to Ruby's platforms
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
-        ${if (attrs.src.meta.identifiers or null) != null then "identifiers" else null} =
-          attrs.src.meta.identifiers;
       }
+      // (lib.optionalAttrs ((attrs.src.meta or { }) ? identifiers) {
+        inherit (attrs.src.meta) identifiers;
+      })
       // meta;
     }
   )
