From: "wchresta" <34962284+wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beeref: init at 2024-06-02
Date: Sat, 22 Feb 2025 23:33:17 +0000
Message-ID: <384365.patch.734a3d52d625@nixpkgs.nixlore.dev>
In-Reply-To: <384365@nixpkgs.nixlore.dev>
References: <384365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384365/commits/734a3d52d625da31b622de21f9f2f5dec11c114b
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version at head includes a pyproject file,
which makes packaging slighly more convenient.

We need to patch out some of the too strict qualifiers
in pyproject's dependencies:

- pyQt6-Qt6 is not necessary, as it is meant to be a
  light version of `pyQt6`. However, `pyQt6` is also
  a depencency.
- pyQt6's strict reliance on 6.7.0 can (apparenly)
  be relaxed in favour of a slighly newer version.
- lxml's strict reliance on 5.1.0 can (apparently)
  be relaxed.
---
 pkgs/by-name/be/beeref/package.nix          | 40 +++++++++++++++++++++
 pkgs/by-name/be/beeref/pyproject.toml.patch | 15 ++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/be/beeref/package.nix
 create mode 100644 pkgs/by-name/be/beeref/pyproject.toml.patch

diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
new file mode 100644
index 000000000000..05e61c330abc
--- /dev/null
+++ b/pkgs/by-name/be/beeref/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "beeref";
+  version = "2024-06-02";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rbreu";
+    repo = "beeref";
+    rev = "caed5c38016c9efea05f78d3f60178e0ba878cd4";
+    hash = "sha256-wA0cqJgyirAqpZYoWjzSTiGX4FraTHXLCLWm2kALWn4=";
+  };
+
+  patches = [
+    ./pyproject.toml.patch
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    exif
+    lxml
+    pyqt6
+    rectangle-packer
+  ];
+
+  meta = with lib; {
+    description = "A Simple Reference Image Viewer";
+    homepage = "https://beeref.org/";
+    changelog = "https://github.com/rbreu/beeref/blob/main/CHANGELOG.rst";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ wchresta ];
+  };
+}
diff --git a/pkgs/by-name/be/beeref/pyproject.toml.patch b/pkgs/by-name/be/beeref/pyproject.toml.patch
new file mode 100644
index 000000000000..4e4a768ab403
--- /dev/null
+++ b/pkgs/by-name/be/beeref/pyproject.toml.patch
@@ -0,0 +1,15 @@
+diff --git a/pyproject.toml b/pyproject.toml
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -20,9 +20,8 @@ authors = [
+ requires-python = ">=3.9,<3.13"
+ dependencies = [
+     "exif>=1.3.5,<=1.6.0",
+-    "lxml==5.1.0",
+-    "pyQt6-Qt6>=6.7.0,<=6.7.0",
+-    "pyQt6>=6.7.0,<=6.7.0",
++    "lxml",
++    "pyQt6",
+     "rectangle-packer>=2.0.1,<=2.0.2",
+ ]
+ 
