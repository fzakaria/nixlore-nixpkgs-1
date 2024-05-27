From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] testers.lycheeLinkCheck: Generalize remapUrl convenience feature
Date: Mon, 27 May 2024 05:55:54 +0000
Message-ID: <315017.patch.25a5fced3c24@nixpkgs.nixlore.dev>
In-Reply-To: <315017@nixpkgs.nixlore.dev>
References: <315017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315017/commits/25a5fced3c24c42b05c02a9a8e3bf3924af82c85
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6b78913688bf7096b474923fbdad00e55b23511)
---
 doc/build-helpers/testers.chapter.md        | 14 ++++++++++++++
 pkgs/build-support/testers/lychee.nix       | 16 ++++++++++++----
 pkgs/tools/networking/lychee/tests/fail.nix |  4 ++--
 pkgs/tools/networking/lychee/tests/ok.nix   |  4 ++--
 4 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 83b102a395ce..bf00de8c41d3 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -82,6 +82,19 @@ It has two modes:
 
 : The path to the files to check.
 
+`remap` (attribe set, optional) {#tester-lycheeLinkCheck-param-remap}
+
+: An attribute set where the attribute names are the URLs to remap.
+
+  The values should be store path strings, derivations or path values.
+
+  Before checking the existence of URLs, if it is equal to the attribute name, it is replaced by the value of the attribute.
+  If it is a subpath of the attribute name, it is replaced by a subpath of the value.
+
+  This is useful for remapping URLs that are not accessible from the build environment.
+
+  Example: `{ "https://blog.example.com" = site; }`
+
 `extraConfig` (attribute set) {#tester-lycheeLinkCheck-param-extraConfig}
 
 : Extra configuration to pass to `lychee` in its [configuration file](https://github.com/lycheeverse/lychee/blob/master/lychee.example.toml).
@@ -92,6 +105,7 @@ It has two modes:
 `lychee` (derivation, optional) {#tester-lycheeLinkCheck-param-lychee}
 
 : The `lychee` package to use.
+
 ## `testVersion` {#tester-testVersion}
 
 Checks that the output from running a command contains the specified version string in it as a whole word.
diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index 7de375c2f45c..35cf84da9e53 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -1,11 +1,19 @@
 deps@{ formats, lib, lychee, stdenv, writeShellApplication }:
 let
+  inherit (lib) concatLists isPath mapAttrsToList;
+  inherit (lib.strings) hasPrefix;
+
+  toURL = v:
+    if builtins.isString v && hasPrefix builtins.storeDir v
+      || isPath v
+    then "file://${v}"
+    else "${v}";
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
   # or doc/builders/testers.chapter.md
   lycheeLinkCheck = {
     site,
-    remapUrl ? null,
+    remap ? { },
     lychee ? deps.lychee,
     extraConfig ? { },
   }:
@@ -17,11 +25,11 @@ let
 
       # These can be overriden with overrideAttrs if needed.
       passthru = {
-        inherit lychee remapUrl;
+        inherit lychee remap;
         config = {
           include_fragments = true;
-        } // lib.optionalAttrs (finalAttrs.passthru.remapUrl != null) {
-          remap = [ "${remapUrl} file://${finalAttrs.site}" ];
+        } // lib.optionalAttrs (finalAttrs.passthru.remap != { }) {
+          remap = mapAttrsToList (name: value: "${name} ${toURL value}") finalAttrs.passthru.remap;
         } // extraConfig;
         online = writeShellApplication {
           name = "run-lychee-online";
diff --git a/pkgs/tools/networking/lychee/tests/fail.nix b/pkgs/tools/networking/lychee/tests/fail.nix
index 3eece61c75ef..970cc6976da1 100644
--- a/pkgs/tools/networking/lychee/tests/fail.nix
+++ b/pkgs/tools/networking/lychee/tests/fail.nix
@@ -7,9 +7,9 @@ let
     echo "<html><body><a href=\".\">index</a></body></html>" > $dist/foo.html
   '';
 
-  linkCheck = testers.lycheeLinkCheck {
+  linkCheck = testers.lycheeLinkCheck rec {
     site = sitePkg + "/dist";
-    remapUrl = "https://example.com";
+    remap = { "https://example.com"= site; };
   };
 
   failure = testers.testBuildFailure linkCheck;
diff --git a/pkgs/tools/networking/lychee/tests/ok.nix b/pkgs/tools/networking/lychee/tests/ok.nix
index 80e4d6c227b5..326cf0c6885e 100644
--- a/pkgs/tools/networking/lychee/tests/ok.nix
+++ b/pkgs/tools/networking/lychee/tests/ok.nix
@@ -6,7 +6,7 @@ let
     echo "<html><body><a href=\"https://example.com/foo.html\">foo</a></body></html>" > $dist/index.html
     echo "<html><body><a href=\".\">index</a></body></html>" > $dist/foo.html
   '';
-in testers.lycheeLinkCheck {
+in testers.lycheeLinkCheck rec {
   site = sitePkg + "/dist";
-  remapUrl = "https://example.com";
+  remap = { "https://example.com" = site; };
 }
