From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.voluptuous-openapi: 0.0.5 -> 0.0.6
Date: Wed, 08 Jan 2025 08:24:31 +0000
Message-ID: <372057.patch.7b8be4a7b864@nixpkgs.nixlore.dev>
In-Reply-To: <372057@nixpkgs.nixlore.dev>
References: <372057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372057/commits/7b8be4a7b8649608a33a4f6455a97c666281bfc3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/voluptuous-openapi/compare/v0.0.5...v0.0.6

Changelog: https://github.com/home-assistant-libs/voluptuous-openapi/releases/tag/v0.0.6
---
 .../python-modules/voluptuous-openapi/default.nix      | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/voluptuous-openapi/default.nix b/pkgs/development/python-modules/voluptuous-openapi/default.nix
index 43a38fa5d3b6..af0b6c3235a2 100644
--- a/pkgs/development/python-modules/voluptuous-openapi/default.nix
+++ b/pkgs/development/python-modules/voluptuous-openapi/default.nix
@@ -11,25 +11,29 @@
 
   # tests
   pytestCheckHook,
+  openapi-schema-validator,
 }:
 
 buildPythonPackage rec {
   pname = "voluptuous-openapi";
-  version = "0.0.5";
+  version = "0.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voluptuous-openapi";
     rev = "v${version}";
-    hash = "sha256-QZi2uxFrYMSJVKIHTRBlGAM1sCD6oIzsZNQH7zkXL8w=";
+    hash = "sha256-D8TafOOGiZO2IpSE7aGB1CVey2zpZgGzZpUvagT9B6Q=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ voluptuous ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    openapi-schema-validator
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "voluptuous_openapi" ];
 
