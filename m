From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio-core: fix evaluation
Date: Thu, 03 Apr 2025 09:50:03 +0000
Message-ID: <395715.patch.cd91dbaeec99@nixpkgs.nixlore.dev>
In-Reply-To: <395715@nixpkgs.nixlore.dev>
References: <395715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395715/commits/cd91dbaeec99e50eef4ecbe10d52dcc12dc56485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index 7a739443c37a..f0b9e0273b8a 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -1,15 +1,38 @@
 {
-  lib,
-  python3Packages,
+  buildPythonApplication,
   fetchFromGitHub,
   fetchpatch,
-  installShellFiles,
   git,
-  spdx-license-list-data,
+  installShellFiles,
+  lib,
+  python,
   replaceVars,
+  setuptools,
+  stdenv,
+  spdx-license-list-data,
+
+  aiofiles,
+  ajsonrpc,
+  bottle,
+  chardet,
+  click,
+  click-completion,
+  colorama,
+  jsondiff,
+  lockfile,
+  marshmallow,
+  pyelftools,
+  pyserial,
+  pytestCheckHook,
+  requests,
+  semantic-version,
+  starlette,
+  tabulate,
+  uvicorn,
+  wsproto,
+  zeroconf,
 }:
 
-with python3Packages;
 buildPythonApplication rec {
   pname = "platformio";
   version = "6.1.18";
@@ -30,7 +53,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
+      interpreter = (python.withPackages (_: propagatedBuildInputs)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -202,9 +225,7 @@ buildPythonApplication rec {
       "test_pkgmanifest.py::test_packages"
     ]);
 
-  passthru = {
-    python = python3Packages.python;
-  };
+  passthru.python = python;
 
   meta = with lib; {
     changelog = "https://github.com/platformio/platformio-core/releases/tag/${src.tag}";
