From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.weblate-schemas: 2024.1 -> 2024.2
Date: Mon, 30 Dec 2024 05:40:43 +0000
Message-ID: <369307.patch.09277b1cfef2@nixpkgs.nixlore.dev>
In-Reply-To: <369307@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307/commits/09277b1cfef2bd141bcd8e3212d2e657e8127c98
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate_schemas/blob/2024.2/CHANGES.rst
---
 .../python-modules/weblate-schemas/default.nix         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 1fff774c1715..b08c60fe350d 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -7,19 +7,20 @@
   jsonschema,
   rfc3987,
   strict-rfc3339,
+  fedora-messaging,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "weblate-schemas";
-  version = "2024.1";
+  version = "2024.2";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "weblate_schemas";
     inherit version;
-    hash = "sha256-nYPLD3VDO1Z97HI79J6Yjj3bWp1xKB79FWPCW146iz4=";
+    hash = "sha256-Y7hWqfv1gZ2sT2fNbWLVDzwbVdB/1rT/oND9p/mkYAs=";
   };
 
   build-system = [ setuptools ];
@@ -31,7 +32,10 @@ buildPythonPackage rec {
     strict-rfc3339
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    fedora-messaging
+    pytestCheckHook
+  ] ++ jsonschema.optional-dependencies.format;
 
   pythonImportsCheck = [ "weblate_schemas" ];
 
