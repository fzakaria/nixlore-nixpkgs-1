From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] python3Packages.abx-pkg: init at 0.6.0
Date: Sat, 09 Nov 2024 20:02:32 +0000
Message-ID: <354836.patch.05f4cc8c6bcf@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/05f4cc8c6bcf8cf7fe58f348c420c38ea78e201b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/abx-pkg/default.nix        | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/abx-pkg/default.nix

diff --git a/pkgs/development/python-modules/abx-pkg/default.nix b/pkgs/development/python-modules/abx-pkg/default.nix
new file mode 100644
index 000000000000..ebba2e50dd81
--- /dev/null
+++ b/pkgs/development/python-modules/abx-pkg/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pip,
+  typing-extensions,
+  platformdirs,
+  pydantic,
+  pydantic-core,
+  pyinfra,
+  ansible,
+  ansible-core,
+  ansible-runner,
+  pytestCheckHook,
+  django,
+  django-stubs,
+  django-admin-data-views,
+  django-pydantic-field,
+  django-jsonform,
+}:
+
+buildPythonPackage rec {
+  pname = "abx-pkg";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArchiveBox";
+    repo = "abx-pkg";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CBHNDXhoiwLRLUJzavV7A3eG5/qfAta1x/b27IyoFIQ=";
+  };
+
+  pythonRelaxDeps = [ "pip" ];
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pip
+    typing-extensions
+    platformdirs
+    pydantic
+    pydantic-core
+  ];
+
+  optional-dependencies = {
+    pyinfra = [ pyinfra ];
+    ansible = [
+      ansible
+      ansible-core
+      ansible-runner
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django
+    django-stubs
+    django-admin-data-views
+    django-pydantic-field
+    django-jsonform
+  ];
+
+  pytestFlagsArray = [ "tests.py" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "abx_pkg" ];
+
+  meta = {
+    changelog = "https://github.com/ArchiveBox/pydantic-pkgr/releases/tag/v${version}";
+    description = "Modern Python library for managing system dependencies with package managers like apt, brew, pip, npm, etc.";
+    homepage = "https://github.com/ArchiveBox/pydantic-pkgr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 503e3b9f71e9..1a4794ffb424 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -35,6 +35,8 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  abx-pkg = callPackage ../development/python-modules/abx-pkg { };
+
   accessible-pygments = callPackage ../development/python-modules/accessible-pygments { };
 
   accelerate = callPackage ../development/python-modules/accelerate { };
