From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 11:28:23 +0000
Message-ID: <340059.patch.c5304f9e9c8c@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059/commits/c5304f9e9c8cc9756c8618d4a8cac5d6771b67ea
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce new optional arguments to `forgejo/generic.nix`:

- `rev`: git revision to use, will also be included in the version string.
- `srcOverride`: for overriding the entire forgejo source.
  Note that `overrideAttrs` does not work for this as the frontend npm
  package must use the same src as the go module but has its source
  specified in an un-overridable let-binding.
- `extraRuntimeInputs`: list of additional packages the forgejo
  executable should have access to during runtime, e.g. for custom
  renderers or other extensions (e.g. git-annex).
---
 pkgs/by-name/fo/forgejo/generic.nix | 46 ++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 6051eb954922..bd8dfea65041 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -1,9 +1,12 @@
 {
   lts ? false,
   version,
+  rev ? null,
+  srcOverride ? null,
   hash,
   npmDepsHash,
   vendorHash,
+  extraRuntimeInputs ? [ ],
   nixUpdateExtraArgs ? [ ],
 }:
 
@@ -28,17 +31,23 @@
 }:
 
 let
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "forgejo";
-    repo = "forgejo";
-    rev = "v${version}";
-    inherit hash;
-  };
+  versionString = if builtins.isString rev then "${version}-${rev}" else version;
+  src =
+    if !builtins.isNull srcOverride then
+      srcOverride
+    else
+      fetchFromGitea {
+        domain = "codeberg.org";
+        owner = "forgejo";
+        repo = "forgejo";
+        rev = if builtins.isString rev then rev else "v${version}";
+        inherit hash;
+      };
 
   frontend = buildNpmPackage {
     pname = "forgejo-frontend";
-    inherit src version npmDepsHash;
+    version = versionString;
+    inherit src npmDepsHash;
 
     patches = [
       ./package-json-npm-build-frontend.patch
@@ -54,8 +63,8 @@ in
 buildGoModule rec {
   pname = "forgejo" + lib.optionalString lts "-lts";
 
+  version = versionString;
   inherit
-    version
     src
     vendorHash
     ;
@@ -95,12 +104,12 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${version}"
+    "-X main.Version=${versionString}"
     "-X 'main.Tags=${lib.concatStringsSep " " tags}'"
   ];
 
   preConfigure = ''
-    export ldflags+=" -X main.ForgejoVersion=$(GITEA_VERSION=${version} make show-version-api)"
+    export ldflags+=" -X main.ForgejoVersion=$(GITEA_VERSION=${versionString} make show-version-api)"
   '';
 
   preCheck = ''
@@ -136,12 +145,15 @@ buildGoModule rec {
     cp -R ./options/locale $out/locale
     wrapProgram $out/bin/gitea \
       --prefix PATH : ${
-        lib.makeBinPath [
-          bash
-          git
-          gzip
-          openssh
-        ]
+        lib.makeBinPath (
+          [
+            bash
+            git
+            gzip
+            openssh
+          ]
+          ++ extraRuntimeInputs
+        )
       }
   '';
 
