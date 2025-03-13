From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python312Packages.ansible-core: 2.18.2 -> 2.18.3
Date: Thu, 13 Mar 2025 18:13:37 +0000
Message-ID: <389579.patch.a83922bf1522@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/a83922bf152256337ef85398f862fef83bd11867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ansible/ansible/blob/v2.18.3/changelogs/CHANGELOG-v2.18.rst
---
 .../python-modules/ansible/core.nix           | 58 +++++++++----------
 1 file changed, 27 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 5c6bf0175247..7cf89891c004 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -8,7 +8,6 @@
   setuptools,
   ansible,
   cryptography,
-  importlib-resources,
   jinja2,
   junit-xml,
   lxml,
@@ -16,7 +15,6 @@
   packaging,
   paramiko,
   ansible-pylibssh,
-  passlib,
   pexpect,
   psutil,
   pycrypto,
@@ -31,13 +29,15 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.18.2";
+  version = "2.18.3";
   pyproject = true;
 
+  disabled = pythonOlder "3.11";
+
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-clsEfTWUIwTrMi65NLmMxUQqw/SdM4J9lxccI4xLabk=";
+    hash = "sha256-jE6spAhFI44mAbm8nb+9T27TUCy4smMnifdc5Hir/e4=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
@@ -66,34 +66,30 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies =
-    [
-      # depend on ansible instead of the other way around
-      ansible
-      # from requirements.txt
-      cryptography
-      jinja2
-      packaging
-      passlib
-      pyyaml
-      resolvelib
-      # optional dependencies
-      junit-xml
-      lxml
-      ncclient
-      paramiko
-      ansible-pylibssh
-      pexpect
-      psutil
-      pycrypto
-      requests
-      scp
-      xmltodict
-    ]
-    ++ lib.optionals windowsSupport [ pywinrm ]
-    ++ lib.optionals (pythonOlder "3.10") [ importlib-resources ];
+  dependencies = [
+    # depend on ansible instead of the other way around
+    ansible
+    # from requirements.txt
+    cryptography
+    jinja2
+    packaging
+    pyyaml
+    resolvelib
+    # optional dependencies
+    junit-xml
+    lxml
+    ncclient
+    paramiko
+    ansible-pylibssh
+    pexpect
+    psutil
+    pycrypto
+    requests
+    scp
+    xmltodict
+  ] ++ lib.optionals windowsSupport [ pywinrm ];
 
-  pythonRelaxDeps = lib.optionals (pythonOlder "3.10") [ "importlib-resources" ];
+  pythonRelaxDeps = [ "resolvelib" ];
 
   postInstall = ''
     export HOME="$(mktemp -d)"
