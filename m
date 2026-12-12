From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prowlpy: 2.0.1 -> 2.0.3
Date: Sat, 12 Dec 2026 03:15:09 +0000
Message-ID: <601146.patch.2f8e4269c8a9@nixpkgs.nixlore.dev>
In-Reply-To: <601146@nixpkgs.nixlore.dev>
References: <601146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601146/commits/2f8e4269c8a9675ec29941e5f1ffb3b2089e4921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OMEGARAZER/prowlpy/compare/v2.0.1...v2.0.3

Changelog: https://github.com/OMEGARAZER/prowlpy/blob/v2.0.3/CHANGELOG.md
---
 pkgs/development/python-modules/prowlpy/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index a6368e345efe..b6416db4fe8d 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -9,24 +9,29 @@
   pytest-cov-stub,
   pytestCheckHook,
   respx,
-  setuptools,
   typer,
+  uv-build,
   xmltodict,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "prowlpy";
-  version = "2.0.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-92r1E/dsXLRzaLXQdahXAPCmSG4T1Ihh/eDFDG3GlmY=";
+    hash = "sha256-ZJpit2lQxP/bA+XvsK4Chj2H8Fi6NK899iHbvt2r3vk=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.0,<0.14.0' uv_build
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     pyreqwest
