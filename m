From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] stdenv: pURL review suggestions
Date: Sun, 29 Jun 2025 21:54:43 +0000
Message-ID: <421125.patch.1f173d017207@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/1f173d017207dc039a1c2494fd88c20d757d864c
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix    | 10 ++++----
 pkgs/build-support/go/module.nix              |  8 ++-----
 .../python/mk-python-derivation.nix           |  8 ++-----
 pkgs/development/ruby-modules/gem/default.nix | 23 ++++++++-----------
 4 files changed, 19 insertions(+), 30 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index caf82cf7de53..92a83de0f051 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -167,10 +167,12 @@ lib.makeOverridable (
       // passthruAttrs
       // {
         inherit name;
-      }
-      # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
-      // lib.optionalAttrs (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) {
-        meta = newMeta;
+
+        # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
+        ${
+          if (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) then "meta" else null
+        } =
+          newMeta;
       };
   in
 
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 2ed86cb759c7..a6d027c6bf06 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -424,12 +424,8 @@ lib.extendMkDerivation {
       meta = {
         # Add default meta information.
         platforms = go.meta.platforms or lib.platforms.all;
-        identifiers = {
-          ${if (finalAttrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
-            finalAttrs.src.meta.identifiers.purl;
-          ${if (finalAttrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
-            finalAttrs.src.meta.identifiers.purls;
-        };
+        ${if (finalAttrs.src.meta.identifiers or null) != null then "identifiers" else null} =
+          finalAttrs.src.meta.identifiers;
       }
       // meta;
     };
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c153d2c01fc0..7450fc2b9bc3 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -416,12 +416,8 @@ let
         # default to python's platforms
         platforms = python.meta.platforms;
         isBuildPythonPackage = python.meta.platforms;
-        identifiers = {
-          ${if (attrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
-            attrs.src.meta.identifiers.purl;
-          ${if (attrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
-            attrs.src.meta.identifiers.purls;
-        };
+        ${if (attrs.src.meta.identifiers or null) != null then "identifiers" else null} =
+          attrs.src.meta.identifiers;
       }
       // meta;
     }
diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index ec4777d1ee50..80ad8fa48413 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -77,6 +77,13 @@ lib.makeOverridable (
               attrs.source.remotes or [ "https://rubygems.org" ]
             );
             inherit (attrs.source) sha256;
+            meta = {
+              identifiers.purlParts = {
+                type = "gem";
+                # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/gem-definition.md
+                spec = "${gemName}@${version}?platform=${platform}";
+              };
+            };
           }
         else if type == "git" then
           fetchgit {
@@ -299,21 +306,9 @@ lib.makeOverridable (
         # default to Ruby's platforms
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
+        ${if (attrs.src.meta.identifiers or null) != null then "identifiers" else null} =
+          attrs.src.meta.identifiers;
       }
-      // (lib.optionalAttrs (type == "gem") {
-        identifiers.purlParts = {
-          type = "gem";
-          # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/gem-definition.md
-          spec = "${gemName}@${version}?platform=${platform}";
-        };
-      })
-      // (lib.optionalAttrs (type == "git") {
-        identifiers = {
-          ${if (src.meta.identifiers.purl or null) != null then "purl" else null} = src.meta.identifiers.purl;
-          ${if (src.meta.identifiers.purls or null) != null then "purls" else null} =
-            src.meta.identifiers.purls;
-        };
-      })
       // meta;
     }
   )
