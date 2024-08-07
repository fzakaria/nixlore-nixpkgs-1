From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible-navigator: migrate from python3Packages
Date: Wed, 07 Aug 2024 21:46:52 +0000
Message-ID: <333097.patch.0717d7fda746@nixpkgs.nixlore.dev>
In-Reply-To: <333097@nixpkgs.nixlore.dev>
References: <333097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333097/commits/0717d7fda74604652937c9597fffdb516739ab8c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix | 52 +++++++++++++++++++
 .../ansible-navigator/default.nix             | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 53 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/an/ansible-navigator/package.nix
 delete mode 100644 pkgs/development/python-modules/ansible-navigator/default.nix

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
new file mode 100644
index 000000000000..a795039d1c21
--- /dev/null
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  pkgs,
+  python3Packages,
+  podman,
+  fetchPypi,
+  buildPythonPackage,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-navigator";
+  version = "24.7.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "ansible_navigator";
+    inherit version;
+    hash = "sha256-XMwJzDxo/VZ+0qy5MLg/Kw/7j3V594qfV+T6jeVEWzg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    ansible-builder
+    ansible-runner
+    podman
+    pkgs.ansible-lint
+    jinja2
+    jsonschema
+    tzdata
+    onigurumacffi
+  ];
+
+  # Tests want to run in tmux
+  doCheck = false;
+
+  pythonImportsCheck = [ "ansible_navigator" ];
+
+  meta = with lib; {
+    description = "Text-based user interface (TUI) for Ansible";
+    homepage = "https://ansible.readthedocs.io/projects/navigator/";
+    changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ melkor333 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ansible-navigator/default.nix b/pkgs/development/python-modules/ansible-navigator/default.nix
deleted file mode 100644
index a795039d1c21..000000000000
--- a/pkgs/development/python-modules/ansible-navigator/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  pkgs,
-  python3Packages,
-  podman,
-  fetchPypi,
-  buildPythonPackage,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "ansible-navigator";
-  version = "24.7.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.10";
-
-  src = fetchPypi {
-    pname = "ansible_navigator";
-    inherit version;
-    hash = "sha256-XMwJzDxo/VZ+0qy5MLg/Kw/7j3V594qfV+T6jeVEWzg=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    ansible-builder
-    ansible-runner
-    podman
-    pkgs.ansible-lint
-    jinja2
-    jsonschema
-    tzdata
-    onigurumacffi
-  ];
-
-  # Tests want to run in tmux
-  doCheck = false;
-
-  pythonImportsCheck = [ "ansible_navigator" ];
-
-  meta = with lib; {
-    description = "Text-based user interface (TUI) for Ansible";
-    homepage = "https://ansible.readthedocs.io/projects/navigator/";
-    changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ melkor333 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1c254588698..c2273763b4dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17346,8 +17346,6 @@ with pkgs;
 
   ansible-doctor = callPackage ../tools/admin/ansible/doctor.nix { };
 
-  ansible-navigator = with python3Packages; toPythonApplication ansible-navigator;
-
   dbus-test-runner = callPackage ../development/tools/dbus-test-runner { };
 
   doq = callPackage ../development/tools/misc/doq { };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 385a851fa147..8d39376485b1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -49,6 +49,7 @@ mapAliases ({
   ansible-doctor = throw "ansible-doctor has been promoted to a top-level attribute name: `pkgs.ansible-doctor`"; # Added 2023-05-16
   ansible-later = throw "ansible-later has been promoted to a top-level attribute name: `pkgs.ansible-later`"; # Added 2023-05-16
   ansible-lint = throw "ansible-lint has been promoted to a top-level attribute name: `pkgs.ansible-lint`"; # Added 2023-05-16
+  ansible-navigator = throw "ansible-navigator has been promoted to a top-level attribute name: pkgs.ansible-navigator"; # Added 2024-08-07
   anyjson = throw "anyjson has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   apache-airflow = throw "apache-airflow has been moved out of pythonPackages and is available as a standalone package"; # added 2023-06-05
   argon2_cffi = argon2-cffi; # added 2022-05-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74e7138a7747..94ff17b566b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -613,8 +613,6 @@ self: super: with self; {
 
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
 
-  ansible-navigator = callPackage ../development/python-modules/ansible-navigator { };
-
   ansible-pylibssh = callPackage ../development/python-modules/ansible-pylibssh { };
 
   ansible-runner = callPackage ../development/python-modules/ansible-runner { };
