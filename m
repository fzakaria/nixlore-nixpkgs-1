From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ansible-navigator: 24.3.2 -> 24.7.0
Date: Mon, 05 Aug 2024 07:30:44 +0000
Message-ID: <332417.patch.8f7e8fb48663@nixpkgs.nixlore.dev>
In-Reply-To: <332417@nixpkgs.nixlore.dev>
References: <332417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332417/commits/8f7e8fb486637459e9b048f38522c3bcc8296cb8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible-navigator/releases/tag/v24.7.0
---
 .../ansible-navigator/default.nix             | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-navigator/default.nix b/pkgs/development/python-modules/ansible-navigator/default.nix
index 96e6330f3815..a795039d1c21 100644
--- a/pkgs/development/python-modules/ansible-navigator/default.nix
+++ b/pkgs/development/python-modules/ansible-navigator/default.nix
@@ -5,18 +5,23 @@
   podman,
   fetchPypi,
   buildPythonPackage,
+  pythonOlder,
 }:
+
 buildPythonPackage rec {
   pname = "ansible-navigator";
-  version = "24.3.2";
-  format = "pyproject";
+  version = "24.7.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IAcZFisB3BOmdxZuGZ3PZcDl2CXsg6ToI/1fdPpkIXw=";
+    pname = "ansible_navigator";
+    inherit version;
+    hash = "sha256-XMwJzDxo/VZ+0qy5MLg/Kw/7j3V594qfV+T6jeVEWzg=";
   };
 
-  buildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     setuptools
     setuptools-scm
   ];
@@ -32,15 +37,15 @@ buildPythonPackage rec {
     onigurumacffi
   ];
 
-  patchPhase = ''
-    # scm_git_archive doesn't exist anymore. Fixed upstream but unreleased
-    # Rev: https://github.com/ansible/ansible-navigator/pull/1716
-    sed -i '/setuptools_scm_git_archive/d' pyproject.toml
-  '';
+  # Tests want to run in tmux
+  doCheck = false;
+
+  pythonImportsCheck = [ "ansible_navigator" ];
 
   meta = with lib; {
     description = "Text-based user interface (TUI) for Ansible";
     homepage = "https://ansible.readthedocs.io/projects/navigator/";
+    changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ melkor333 ];
   };
