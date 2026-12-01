From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.smp: 4.1.0 -> 4.3.0
Date: Tue, 01 Dec 2026 17:19:59 +0000
Message-ID: <596191.patch.d7bca6d89af5@nixpkgs.nixlore.dev>
In-Reply-To: <596191@nixpkgs.nixlore.dev>
References: <596191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596191/commits/d7bca6d89af518c75177f4efa6639ed7db33f9ea
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the build backend to hatchling and hatch-vcs.
Upstream now requires cbor2 6. Nixpkgs has cbor2 6.1.4, thus the
pythonRelaxDeps for cbor2 is not necessary.
Upstream removed support for Python 3.9 and the eval-type-backport
dependency.

Version 4.3.0 removes MCUbootModeQueryResponse,
BootloaderInformationReadRequest.query and
BootloaderInformationReadResponse.response.

Changelog: https://github.com/JPHutchins/smp/compare/4.1.0...4.3.0
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/smp/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/smp/default.nix b/pkgs/development/python-modules/smp/default.nix
index 9f4e65e45917..c2d677466985 100644
--- a/pkgs/development/python-modules/smp/default.nix
+++ b/pkgs/development/python-modules/smp/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatch-vcs,
+  hatchling,
   cbor2,
   crcmod,
-  eval-type-backport,
   pydantic,
   pyprojectVersionPatchHook,
   pytestCheckHook,
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "smp";
-  version = "4.1.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JPHutchins";
     repo = "smp";
     tag = version;
-    hash = "sha256-RjecTnMYNcJeD7wqq4FkwRvEgTn5V/RwMfOjf2dqQ+U=";
+    hash = "sha256-rUHRV42tbsCi0gQ0ZU5ArJeo4zPzBHv2uHKf54P5A4s=";
   };
 
   nativeBuildInputs = [
@@ -28,20 +28,16 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    poetry-core
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
     cbor2
     crcmod
-    eval-type-backport
     pydantic
   ];
 
-  pythonRelaxDeps = [
-    "cbor2"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
