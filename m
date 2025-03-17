From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] inflate64: init at 1.0.1
Date: Mon, 17 Mar 2025 22:49:58 +0000
Message-ID: <390799.patch.f748c78b3482@nixpkgs.nixlore.dev>
In-Reply-To: <390799@nixpkgs.nixlore.dev>
References: <390799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390799/commits/f748c78b348254b93589704ab357931d63f58248
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ByteSudoer <ByteSudoer@users.noreply.github.com>
Co-authored-by: PopeRigby <poperigby@mailbox.org>
(cherry picked from commit 68503547dfdca7ee29cd95da178cff55512ba90b)
---
 .../python-modules/inflate64/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/inflate64/default.nix

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
new file mode 100644
index 000000000000..35da809726c4
--- /dev/null
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "inflate64";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "miurahr";
+    repo = "inflate64";
+    tag = "v${version}";
+    hash = "sha256-deFx8NMbGLP51CdNvmZ25LQ5FLPBb1PB3QhGhIfTMfc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "inflate64"
+  ];
+
+  meta = {
+    description = "Compress and decompress with Enhanced Deflate compression algorithm";
+    homepage = "https://codeberg.org/miurahr/inflate64";
+    changelog = "https://codeberg.org/miurahr/inflate64/src/tag/v${version}/docs/Changelog.rst#v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      pitkling
+      PopeRigby
+    ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d50e935b02c3..4f0f6207a909 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6227,6 +6227,8 @@ self: super: with self; {
 
   infinity = callPackage ../development/python-modules/infinity { };
 
+  inflate64 = callPackage ../development/python-modules/inflate64 { };
+
   inflect = callPackage ../development/python-modules/inflect { };
 
   inflection = callPackage ../development/python-modules/inflection { };
