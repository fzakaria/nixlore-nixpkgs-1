From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] buildstream: Add `buildbox` as a dependency
Date: Sun, 29 Jun 2025 12:12:26 +0000
Message-ID: <420968.patch.32cbafd22645@nixpkgs.nixlore.dev>
In-Reply-To: <420968@nixpkgs.nixlore.dev>
References: <420968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420968/commits/32cbafd22645bca6c0435d83a57399f2d119c26e
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildbox is needed at runtime *and* during builds. Without `buildbox`
available to the package, or otherwise in `$PATH`, Buildstream will not
run.

(cherry picked from commit b850eb81e21438f79928e9ce62a17c948db22ee1)
---
 pkgs/by-name/bu/buildstream/package.nix | 37 +++++++++++++------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index cefd4f1f28c3..17e7b3a146d8 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -34,26 +34,27 @@ python3Packages.buildPythonApplication rec {
     setuptools-scm
   ];
 
-  dependencies = with python3Packages; [
-    click
-    dulwich
-    grpcio
-    jinja2
-    markupsafe
-    packaging
-    pluginbase
-    protobuf
-    psutil
-    pyroaring
-    requests
-    ruamel-yaml
-    ruamel-yaml-clib
-    tomlkit
-    ujson
-  ];
+  dependencies =
+    [ buildbox ]
+    ++ (with python3Packages; [
+      click
+      dulwich
+      grpcio
+      jinja2
+      markupsafe
+      packaging
+      pluginbase
+      protobuf
+      psutil
+      pyroaring
+      requests
+      ruamel-yaml
+      ruamel-yaml-clib
+      tomlkit
+      ujson
+    ]);
 
   buildInputs = [
-    buildbox
     fuse3
     lzip
     patch
