From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Fri, 28 Feb 2025 16:05:38 +0000
Message-ID: <385824.patch.358f9287bb31@nixpkgs.nixlore.dev>
In-Reply-To: <385824@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824/commits/358f9287bb31bd7cff59aa37384f95adba59d213
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hawkmoth/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/hawkmoth/default.nix

diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
new file mode 100644
index 000000000000..ff0d98f2334b
--- /dev/null
+++ b/pkgs/development/python-modules/hawkmoth/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  libclang,
+  sphinx,
+  clang,
+  pytestCheckHook,
+  strictyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "hawkmoth";
+  version = "0.21.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jnikula";
+    repo = "hawkmoth";
+    tag = "v${version}";
+    hash = "sha256-ePi7whsibStYwG75Eso7A0GkSbn8JesacaDU5IRF9iE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    libclang
+    sphinx
+  ];
+  propagatedBuildInputs = [ clang ];
+
+  nativeCheckInputs = [
+    clang
+    pytestCheckHook
+    strictyaml
+  ];
+  pythonImportsCheck = [ "hawkmoth" ];
+
+  meta = {
+    description = "Sphinx Autodoc for C";
+    homepage = "https://jnikula.github.io/hawkmoth/";
+    changelog = "https://github.com/jnikula/hawkmoth/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.cynerd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d8fcb86fbea..62a395240908 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6324,6 +6324,8 @@ self: super: with self; {
 
   hawkauthlib = callPackage ../development/python-modules/hawkauthlib { };
 
+  hawkmoth = callPackage ../development/python-modules/hawkmoth { };
+
   haystack-ai = callPackage ../development/python-modules/haystack-ai { };
 
   hcloud = callPackage ../development/python-modules/hcloud { };
