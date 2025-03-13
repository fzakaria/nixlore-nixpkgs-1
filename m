From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python312Packages.ansible: 11.2.0 -> 11.3.0
Date: Thu, 13 Mar 2025 18:13:38 +0000
Message-ID: <389579.patch.1a9f4af0e300@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/1a9f4af0e3003b5cb25bb989e59f54081951960f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ansible-community/ansible-build-data/blob/11.3.0/11/CHANGELOG-v11.rst
---
 .../python-modules/ansible/default.nix        | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 893a4f569b90..df8c6e7b8400 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -3,6 +3,7 @@
   pythonOlder,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   jsonschema,
   jxmlease,
   ncclient,
@@ -22,25 +23,27 @@
 
 let
   pname = "ansible";
-  version = "11.2.0";
+  version = "11.3.0";
 in
 buildPythonPackage {
   inherit pname version;
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XFbXubyf2F+iDxT0gB6ImkWnq4O7EXdq11no+mdRCtQ=";
+    hash = "sha256-kLQJ9jDcbVWCJECaOUgxTt4bzabbLQPBdwjO9hF6YQM=";
   };
 
-  postPatch = ''
-    # we make ansible-core depend on ansible, not the other way around
-    sed -Ei '/ansible-core/d' setup.py
-  '';
+  # we make ansible-core depend on ansible, not the other way around,
+  # since when you install ansible-core you will not have ansible
+  # executables installed in the PATH variable
+  pythonRemoveDeps = [ "ansible-core" ];
 
-  propagatedBuildInputs = lib.unique (
+  build-system = [ setuptools ];
+
+  dependencies = lib.unique (
     [
       # Support ansible collections by default, make all others optional
       # ansible.netcommon
@@ -62,7 +65,7 @@ buildPythonPackage {
       # add the dependencies for the collections you need conditionally and install
       # ansible using overrides to enable the collections you need.
     ]
-    ++ lib.optionals (withJunos) [
+    ++ lib.optionals withJunos [
       # ansible_collections/junipernetworks/junos/requirements.txt
       jxmlease
       ncclient
@@ -71,7 +74,7 @@ buildPythonPackage {
       scp
       xmltodict
     ]
-    ++ lib.optionals (withNetbox) [
+    ++ lib.optionals withNetbox [
       # ansible_collections/netbox/netbox/pyproject.toml
       pynetbox
     ]
