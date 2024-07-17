From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: 1.13.2 -> 1.14.0
Date: Wed, 17 Jul 2024 16:09:11 +0000
Message-ID: <327958.patch.5d27ce62eea3@nixpkgs.nixlore.dev>
In-Reply-To: <327958@nixpkgs.nixlore.dev>
References: <327958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327958/commits/5d27ce62eea3f8a1ffeb7d3c3de707542d14ed8b
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/detachhead/basedpyright/compare/refs/tags/v1.13.2...v1.14.0

Changelog: https://github.com/detachhead/basedpyright/releases/tag/1.14.0
---
 pkgs/by-name/ba/basedpyright/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 053ab265301b..d41872eab424 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -11,13 +11,13 @@
 }:
 
 let
-  version = "1.13.2";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "detachhead";
     repo = "basedpyright";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Qi5MYyNrEH56hNa2HHeSrnZQvJTkLXVIpCHUJCzOM+c=";
+    hash = "sha256-WNXIlBdnubV8hbhLXNOpoO5llN0h3G820BkX5cgRU1A=";
   };
 
   patchedPackageJSON = runCommand "package.json" { } ''
@@ -27,7 +27,7 @@ let
       ' ${src}/package.json > $out
   '';
 
-  pyright-root = buildNpmPackage {
+  basedpyright-root = buildNpmPackage {
     pname = "pyright-root";
     inherit version src;
     npmDepsHash = "sha256-63kUhKrxtJhwGCRBnxBfOFXs2ARCNn+OOGu6+fSJey4=";
@@ -43,11 +43,11 @@ let
     '';
   };
 
-  pyright-internal = buildNpmPackage {
+  basedpyright-internal = buildNpmPackage {
     pname = "pyright-internal";
     inherit version src;
     sourceRoot = "${src.name}/packages/pyright-internal";
-    npmDepsHash = "sha256-eEBlX2F3B/njTb2sONXzDqe+a2TVddam7NDXt5s8QFs=";
+    npmDepsHash = "sha256-68+HmPFsiC01c+B0zD/b8FTemzVrc6wnUvcjWj5uWNo=";
     dontNpmBuild = true;
     # FIXME: Remove this flag when TypeScript 5.5 is released
     npmFlags = [ "--legacy-peer-deps" ];
@@ -75,7 +75,7 @@ let
     ];
   };
 
-  docstubs = stdenvNoCC.mkDerivation {
+  basedpyright-docstubs = stdenvNoCC.mkDerivation {
     name = "docstubs";
     inherit src;
     buildInputs = [ docify ];
@@ -94,15 +94,14 @@ buildNpmPackage rec {
   inherit version src;
 
   sourceRoot = "${src.name}/packages/pyright";
-  npmDepsHash = "sha256-JIpbef6ADktKILifRra4jrfdLHY1o/eFsdVkwQupMZw=";
+  npmDepsHash = "sha256-SN1x7D+HZHRmlixTzZFcuG929lEEWpd813EtgwHtdRM=";
 
   postPatch = ''
     chmod +w ../../
-    mkdir ../../docstubs
-    ln -s ${docstubs}/stubs ../../docstubs
-    ln -s ${pyright-root}/node_modules ../../node_modules
+    ln -s ${basedpyright-docstubs} ../../docstubs
+    ln -s ${basedpyright-root}/node_modules ../../node_modules
     chmod +w ../pyright-internal
-    ln -s ${pyright-internal}/node_modules ../pyright-internal/node_modules
+    ln -s ${basedpyright-internal}/node_modules ../pyright-internal/node_modules
   '';
 
   postInstall = ''
