From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyinfra: 3.1.1 -> 3.2
Date: Fri, 10 Jan 2025 00:59:34 +0000
Message-ID: <372525.patch.b3d4eb252dfd@nixpkgs.nixlore.dev>
In-Reply-To: <372525@nixpkgs.nixlore.dev>
References: <372525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372525/commits/b3d4eb252dfdce33c47b1039646a10cfc2eef5f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinfra/default.nix        | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index d74e056ffadf..1a2aa719e568 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -2,11 +2,10 @@
   lib,
   buildPythonPackage,
   click,
-  colorama,
-  configparser,
   distro,
   fetchFromGitHub,
   gevent,
+  importlib-metadata,
   jinja2,
   packaging,
   paramiko,
@@ -14,7 +13,6 @@
   python-dateutil,
   pythonOlder,
   pywinrm,
-  pyyaml,
   setuptools,
   typeguard,
   typing-extensions,
@@ -22,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "pyinfra";
-  version = "3.1.1";
+  version = "3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -31,26 +29,26 @@ buildPythonPackage rec {
     owner = "Fizzadar";
     repo = "pyinfra";
     tag = "v${version}";
-    hash = "sha256-NHQpYOXlqFU4BtiwiESGV8pM0O8kqCz2TpXOGz8T4zQ=";
+    hash = "sha256-l0RD4lOLjzM9Ydf7vJr+PXpUGsVdAZN/dTUFJ3fo078=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    click
-    colorama
-    configparser
-    distro
-    gevent
-    jinja2
-    packaging
-    paramiko
-    python-dateutil
-    pywinrm
-    pyyaml
-    setuptools
-    typeguard
-  ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  dependencies =
+    [
+      click
+      distro
+      gevent
+      jinja2
+      packaging
+      paramiko
+      python-dateutil
+      pywinrm
+      setuptools
+      typeguard
+    ]
+    ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ]
+    ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
