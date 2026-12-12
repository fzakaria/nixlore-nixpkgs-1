From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sphinx-lint: 1.0.2 -> 1.1.0
Date: Sat, 12 Dec 2026 15:11:16 +0000
Message-ID: <601391.patch.07595930f0d7@nixpkgs.nixlore.dev>
In-Reply-To: <601391@nixpkgs.nixlore.dev>
References: <601391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601391/commits/07595930f0d759c3193659c6b0bc9a503b777798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sphinx-contrib/sphinx-lint/releases/tag/v1.1.0

The new benchmark tests use the benchmark fixture from pytest-codspeed.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit d6b831701e3b0e88789db811a3b986659b88a12d)
---
 pkgs/development/python-modules/sphinx-lint/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-lint/default.nix b/pkgs/development/python-modules/sphinx-lint/default.nix
index fe1428b4711e..5e62f631b2e4 100644
--- a/pkgs/development/python-modules/sphinx-lint/default.nix
+++ b/pkgs/development/python-modules/sphinx-lint/default.nix
@@ -6,20 +6,21 @@
   hatchling,
   polib,
   regex,
+  pytest-codspeed,
   pytestCheckHook,
   pytest-cov-stub,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-lint";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sphinx-contrib";
     repo = "sphinx-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cg/14asXB1ivKSoGuLghne7kmQiXuimYTUqmdVqba6M=";
+    hash = "sha256-kUERAsEZMV0rFNTaqdaiVKabMTKyXiOQ8io6ayIGLTU=";
   };
 
   build-system = [
@@ -33,6 +34,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    pytest-codspeed
     pytestCheckHook
     pytest-cov-stub
   ];
