From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.6.9 -> 0.6.10
Date: Mon, 19 May 2025 06:45:10 +0000
Message-ID: <408619.patch.fda9a388a8c5@nixpkgs.nixlore.dev>
In-Reply-To: <408619@nixpkgs.nixlore.dev>
References: <408619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408619/commits/fda9a388a8c5bd169d138d881c99f60da6996337
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/refs/tags/v0.6.9...refs/tags/v0.6.10

Changelog: https://github.com/open-webui/open-webui/blob/v0.6.10/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index cec370f058bd..6bc1523d14d5 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -2,24 +2,34 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  python312,
+  fetchpatch2,
+  python3Packages,
   nixosTests,
   fetchurl,
 }:
 let
   pname = "open-webui";
-  version = "0.6.9";
+  version = "0.6.10";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-Eib5UpPPQHXHOBVWrsNH1eEJrF8Vx9XshGYUnnAehpM=";
+    hash = "sha256-OZPZlF6tXzfuFU8/ZavE67E8+XdRu+7oCA1eD0EA9fg=";
   };
 
   frontend = buildNpmPackage rec {
     inherit pname version src;
 
+    patches = [
+      # Git is not available in the sandbox
+      # Remove this patch at the next release
+      (fetchpatch2 {
+        url = "https://github.com/open-webui/open-webui/commit/ed0659aca60eedadadba4362b309015b4a8368c6.patch";
+        hash = "sha256-lTzCdAk9gagIfN5Ld1tCS3gp/oVm4+CRy/lD42702WM=";
+      })
+    ];
+
     # the backend for run-on-client-browser python execution
     # must match lock file in open-webui
     # TODO: should we automate this?
@@ -30,7 +40,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-Vcc8ExET53EVtNUhb4JoxYIUWoQ++rVTpxUPgcZ+GNI=";
+    npmDepsHash = "sha256-F/xum76SHFwX/77kPHTFayJ00wv6ZWE09hw8taUbMMQ=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
@@ -57,11 +67,11 @@ let
     '';
   };
 in
-python312.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   inherit pname version src;
   pyproject = true;
 
-  build-system = with python312.pkgs; [ hatchling ];
+  build-system = with python3Packages; [ hatchling ];
 
   # Not force-including the frontend build directory as frontend is managed by the `frontend` derivation above.
   postPatch = ''
@@ -80,7 +90,7 @@ python312.pkgs.buildPythonApplication rec {
   ];
 
   dependencies =
-    with python312.pkgs;
+    with python3Packages;
     [
       accelerate
       aiocache
@@ -118,6 +128,7 @@ python312.pkgs.buildPythonApplication rec {
       google-auth-httplib2
       google-auth-oauthlib
       google-cloud-storage
+      google-genai
       google-generativeai
       googleapis-common-protos
       iso-639
