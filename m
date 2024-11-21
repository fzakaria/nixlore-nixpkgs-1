From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.weblate-schemas: 2024.1 -> 2024.2
Date: Thu, 21 Nov 2024 14:56:56 +0000
Message-ID: <357919.patch.3662b6d810b8@nixpkgs.nixlore.dev>
In-Reply-To: <357919@nixpkgs.nixlore.dev>
References: <357919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357919/commits/3662b6d810b8ed58126beab4a62982a8b695a543
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate_schemas/blob/2024.2/CHANGES.rst
---
 .../python-modules/weblate-schemas/default.nix         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 1fff774c1715..98ce5855bdb8 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -8,18 +8,19 @@
   rfc3987,
   strict-rfc3339,
   pytestCheckHook,
+  fedora-messaging,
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
+    pytestCheckHook
+    fedora-messaging
+  ];
 
   pythonImportsCheck = [ "weblate_schemas" ];
 
