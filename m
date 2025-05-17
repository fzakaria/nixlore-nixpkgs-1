From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] sourcehut.buildsrht: 0.89.15 -> 0.95.1
Date: Sat, 17 May 2025 15:34:22 +0000
Message-ID: <408022.patch.4854c2116d62@nixpkgs.nixlore.dev>
In-Reply-To: <408022@nixpkgs.nixlore.dev>
References: <408022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408022/commits/4854c2116d62241a02b6146f3af78e804e68379c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7e194630ab99c3d8472974a50dc79e5730642e8)
---
 .../version-management/sourcehut/builds.nix   | 44 ++++++++++---------
 .../core-go-update/builds/patch-deps.patch    | 25 +++++++++++
 2 files changed, 49 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/applications/version-management/sourcehut/patches/core-go-update/builds/patch-deps.patch

diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
index e4ef91162b11..5896f6b68149 100644
--- a/pkgs/applications/version-management/sourcehut/builds.nix
+++ b/pkgs/applications/version-management/sourcehut/builds.nix
@@ -14,57 +14,54 @@
   unzip,
   pip,
   pythonOlder,
-  setuptools,
+  setuptools-scm,
 }:
 let
-  version = "0.89.15";
+  version = "0.95.1";
   gqlgen = import ./fix-gqlgen-trimpath.nix {
     inherit unzip;
-    gqlgenVersion = "0.17.39";
+    gqlgenVersion = "0.17.64";
   };
 
+  patches = [ ./patches/core-go-update/builds/patch-deps.patch ];
+
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "builds.sr.ht";
     rev = version;
-    hash = "sha256-rmNaBnTPDDQO/ImkGkMwW8fyjQyBUBchTEnbtAK24pw=";
+    hash = "sha256-On/dKqIuqsCLAgYkJQOeYL7Ne983JzEYKhuLpD5vNu4=";
   };
 
   buildsrht-api = buildGoModule (
     {
-      inherit src version;
+      inherit src version patches;
       pname = "buildsrht-api";
       modRoot = "api";
-      vendorHash = "sha256-dwpuB+aYqzhGSdGVq/F9FTdHWMBkGMtVuZ7I3hB3b+Q=";
+      vendorHash = "sha256-GOM7fmJvfPJW3+XzvlwQZ9hBknlXwBKjGSmtIiapleY=";
     }
     // gqlgen
   );
 
   buildsrht-worker = buildGoModule (
     {
-      inherit src version;
+      inherit src version patches;
       pname = "buildsrht-worker";
       modRoot = "worker";
-      vendorHash = "sha256-dwpuB+aYqzhGSdGVq/F9FTdHWMBkGMtVuZ7I3hB3b+Q=";
+      vendorHash = "sha256-nEXnCeUxlUMNUqhe82MKREXcaC9pvqZqyqhyQW+jQjQ=";
     }
     // gqlgen
   );
 in
 buildPythonPackage rec {
-  inherit src version;
+  inherit src version patches;
   pname = "buildsrht";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "all: api worker" ""
-  '';
-
   nativeBuildInputs = [
     pip
-    setuptools
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
@@ -78,9 +75,14 @@ buildPythonPackage rec {
     lxml
   ];
 
-  preBuild = ''
-    export PKGVER=${version}
-    export SRHT_PATH=${srht}/${python.sitePackages}/srht
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
   '';
 
   postInstall = ''
@@ -89,8 +91,10 @@ buildPythonPackage rec {
 
     cp -r images $out/lib
     cp contrib/submit_image_build $out/bin/builds.sr.ht
-    ln -s ${buildsrht-api}/bin/api $out/bin/buildsrht-api
-    ln -s ${buildsrht-worker}/bin/worker $out/bin/buildsrht-worker
+    ln -s ${buildsrht-api}/bin/api $out/bin/builds.sr.ht-api
+    ln -s ${buildsrht-worker}/bin/worker $out/bin/builds.sr.ht-worker
+    install -Dm644 schema.sql $out/share/sourcehut/builds.sr.ht-schema.sql
+    make install-share
   '';
 
   pythonImportsCheck = [ "buildsrht" ];
diff --git a/pkgs/applications/version-management/sourcehut/patches/core-go-update/builds/patch-deps.patch b/pkgs/applications/version-management/sourcehut/patches/core-go-update/builds/patch-deps.patch
new file mode 100644
index 000000000000..27017b57ed8c
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/patches/core-go-update/builds/patch-deps.patch
@@ -0,0 +1,25 @@
+diff --git a/go.mod b/go.mod
+index 07f7c64..972b258 100644
+--- a/go.mod
++++ b/go.mod
+@@ -5,7 +5,7 @@ go 1.22.5
+ toolchain go1.24.0
+ 
+ require (
+-	git.sr.ht/~sircmpwn/core-go v0.0.0-20250304085405-cbf919e45b5b
++	git.sr.ht/~sircmpwn/core-go v0.0.0-20250311210855-6ba248d8be1b
+ 	git.sr.ht/~sircmpwn/dowork v0.0.0-20241216125407-2b00aa42322c
+ 	github.com/99designs/gqlgen v0.17.64
+ 	github.com/Masterminds/squirrel v1.5.4
+diff --git a/go.sum b/go.sum
+index aaccf89..73bfe7c 100644
+--- a/go.sum
++++ b/go.sum
+@@ -1,5 +1,7 @@
+ git.sr.ht/~sircmpwn/core-go v0.0.0-20250304085405-cbf919e45b5b h1:d76irAQODAtl5G1zmKfwf60544fyGz74YT9k+7yYVxc=
+ git.sr.ht/~sircmpwn/core-go v0.0.0-20250304085405-cbf919e45b5b/go.mod h1:UHi3kXwgfZ/DIbMu5LeqZb3KrY/jsdUDefc8+3YWC3c=
++git.sr.ht/~sircmpwn/core-go v0.0.0-20250311210855-6ba248d8be1b h1:UuQxEJrh/NNdmaVcK34opEz7ypXnPyxeRcT7Aigz+7E=
++git.sr.ht/~sircmpwn/core-go v0.0.0-20250311210855-6ba248d8be1b/go.mod h1:UHi3kXwgfZ/DIbMu5LeqZb3KrY/jsdUDefc8+3YWC3c=
+ git.sr.ht/~sircmpwn/dowork v0.0.0-20241216125407-2b00aa42322c h1:v2opuaN0C5ZpuCifRNR9ZQ8V9IG+Ja80otK1MFj5RnI=
+ git.sr.ht/~sircmpwn/dowork v0.0.0-20241216125407-2b00aa42322c/go.mod h1:8neHEO3503w/rNtttnR0JFpQgM/GFhaafVwvkPsFIDw=
+ git.sr.ht/~sircmpwn/getopt v0.0.0-20191230200459-23622cc906b3/go.mod h1:wMEGFFFNuPos7vHmWXfszqImLppbc0wEhh6JBfJIUgw=
