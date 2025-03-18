From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] multivolumefile: init at 0.2.3
Date: Tue, 18 Mar 2025 06:39:18 +0000
Message-ID: <390871.patch.697010f02704@nixpkgs.nixlore.dev>
In-Reply-To: <390871@nixpkgs.nixlore.dev>
References: <390871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390871/commits/697010f027041c184cefdae5d5e0eab253ff007c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ByteSudoer <ByteSudoer@users.noreply.github.com>
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
Co-authored-by: PopeRigby <poperigby@mailbox.org>
(cherry picked from commit 3e0553a4c99469ee86574c17ae4b3f814d5d1e5d)
---
 .../multivolumefile/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/multivolumefile/default.nix

diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
new file mode 100644
index 000000000000..5ae5bacb33f4
--- /dev/null
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  setuptools,
+  setuptools-scm,
+  hypothesis,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "multivolumefile";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = "multivolume";
+    tag = "v${version}";
+    hash = "sha256-7gjfF7biQZOcph2dfwi2ouDn/uIYik/KBQ0k6u5Ne+Q=";
+  };
+
+  postPatch =
+    # Fix typo: `tools` -> `tool`
+    # upstream PR: https://codeberg.org/miurahr/multivolume/pulls/9
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'tools.setuptools_scm' 'tool.setuptools_scm'
+    '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "multivolumefile"
+  ];
+
+  meta = {
+    description = "Library to provide a file-object wrapping multiple files as virtually like as a single file";
+    homepage = "https://codeberg.org/miurahr/multivolume";
+    changelog = "https://codeberg.org/miurahr/multivolume/src/tag/v${version}/Changelog.rst#v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      pitkling
+      PopeRigby
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f0f6207a909..fbc6aa36e9fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8454,6 +8454,8 @@ self: super: with self; {
 
   multitasking = callPackage ../development/python-modules/multitasking { };
 
+  multivolumefile = callPackage ../development/python-modules/multivolumefile { };
+
   munch = callPackage ../development/python-modules/munch { };
 
   mung = callPackage ../development/python-modules/mung { };
