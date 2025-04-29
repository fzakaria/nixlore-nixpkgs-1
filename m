From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Tue, 29 Apr 2025 15:24:03 +0000
Message-ID: <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
In-Reply-To: <402850@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850/commits/48ad608c3b41c2987fbe67b9d89adedadee44169
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/highctidh/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/highctidh/default.nix

diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
new file mode 100644
index 000000000000..446681574df6
--- /dev/null
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  pytestCheckHook,
+  fetchFromGitea,
+}:
+buildPythonPackage rec {
+  pname = "highctidh";
+  version = "1.0.2025051200";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "vula";
+    repo = "highctidh";
+    tag = "v${version}";
+    hash = "sha256-wGJv9UHAFfCOpTrr8THVk0DC+JUtj3gYYOf6o3EaSqg=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "highctidh"
+  ];
+
+  meta = {
+    description = "Fork of high-ctidh as as a portable shared library with Python bindings";
+    homepage = "https://codeberg.org/vula/highctidh";
+    license = lib.licenses.publicDomain;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [
+      lorenzleutgeb
+      mightyiam
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d06ec96f325..63f93130d733 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6306,6 +6306,8 @@ self: super: with self; {
 
   hieroglyph = callPackage ../development/python-modules/hieroglyph { };
 
+  highctidh = callPackage ../development/python-modules/highctidh { };
+
   highdicom = callPackage ../development/python-modules/highdicom { };
 
   highspy = callPackage ../development/python-modules/highspy { };
