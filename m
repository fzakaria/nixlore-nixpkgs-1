From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible-navigator: modernize and make build again
Date: Wed, 07 Aug 2024 21:46:53 +0000
Message-ID: <333097.patch.64646ebabe41@nixpkgs.nixlore.dev>
In-Reply-To: <333097@nixpkgs.nixlore.dev>
References: <333097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333097/commits/64646ebabe41750406e7876b93dd1fdf12bd5a1f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible-navigator: modernize
---
 pkgs/by-name/an/ansible-navigator/package.nix | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index a795039d1c21..fd5615178524 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -1,23 +1,20 @@
 {
   lib,
-  pkgs,
   python3Packages,
   podman,
   fetchPypi,
-  buildPythonPackage,
-  pythonOlder,
+  ansible-lint,
 }:
-
-buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "ansible-navigator";
   version = "24.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = python3Packages.pythonOlder "3.10";
 
   src = fetchPypi {
-    pname = "ansible_navigator";
     inherit version;
+    pname = "ansible_navigator";
     hash = "sha256-XMwJzDxo/VZ+0qy5MLg/Kw/7j3V594qfV+T6jeVEWzg=";
   };
 
@@ -26,15 +23,16 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     ansible-builder
     ansible-runner
-    podman
-    pkgs.ansible-lint
     jinja2
     jsonschema
     tzdata
+    pyyaml
     onigurumacffi
+    ansible-lint
+    podman
   ];
 
   # Tests want to run in tmux
@@ -42,11 +40,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ansible_navigator" ];
 
-  meta = with lib; {
+  meta = {
     description = "Text-based user interface (TUI) for Ansible";
     homepage = "https://ansible.readthedocs.io/projects/navigator/";
     changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ melkor333 ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ melkor333 ];
   };
 }
