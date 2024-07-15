From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] linode-cli: nixfmt format
Date: Mon, 15 Jul 2024 16:00:42 +0000
Message-ID: <327408.patch.050f873c0eea@nixpkgs.nixlore.dev>
In-Reply-To: <327408@nixpkgs.nixlore.dev>
References: <327408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327408/commits/050f873c0eea4a5ceb91710f5bf8b13f77491009
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/linode-cli/default.nix     | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
index 05566b42cec4..5d28513787e8 100644
--- a/pkgs/tools/virtualization/linode-cli/default.nix
+++ b/pkgs/tools/virtualization/linode-cli/default.nix
@@ -1,17 +1,18 @@
-{ buildPythonApplication
-, colorclass
-, fetchPypi
-, fetchurl
-, installShellFiles
-, lib
-, linode-metadata
-, openapi3
-, packaging
-, pyyaml
-, requests
-, rich
-, setuptools
-, terminaltables
+{
+  buildPythonApplication,
+  colorclass,
+  fetchPypi,
+  fetchurl,
+  installShellFiles,
+  lib,
+  linode-metadata,
+  openapi3,
+  packaging,
+  pyyaml,
+  requests,
+  rich,
+  setuptools,
+  terminaltables,
 }:
 
 let
@@ -37,9 +38,7 @@ buildPythonApplication rec {
     hash = "sha256-OCnO7Bf2tDnC4g7kYS0WFlV9plAS25GbzRO6mpDYYxk=";
   };
 
-  patches = [
-    ./remove-update-check.patch
-  ];
+  patches = [ ./remove-update-check.patch ];
 
   # remove need for git history
   prePatch = ''
@@ -87,7 +86,10 @@ buildPythonApplication rec {
     downloadPage = "https://pypi.org/project/linode-cli";
     homepage = "https://github.com/linode/linode-cli";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ryantm techknowlogick ];
+    maintainers = with lib.maintainers; [
+      ryantm
+      techknowlogick
+    ];
     mainProgram = "linode-cli";
   };
 }
