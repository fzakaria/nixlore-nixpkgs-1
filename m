From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.conda-index: init at 0.6.1
Date: Tue, 08 Jul 2025 17:43:05 +0000
Message-ID: <423544.patch.c21c75c45415@nixpkgs.nixlore.dev>
In-Reply-To: <423544@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544/commits/c21c75c454158c043128fadf6943233dcab9dd59
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-index/default.nix    | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/conda-index/default.nix

diff --git a/pkgs/development/python-modules/conda-index/default.nix b/pkgs/development/python-modules/conda-index/default.nix
new file mode 100644
index 000000000000..858161890afa
--- /dev/null
+++ b/pkgs/development/python-modules/conda-index/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  conda-package-streaming,
+  filelock,
+  jinja2,
+  ruamel-yaml,
+  zstandard,
+  click,
+  msgpack,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "conda-build";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "conda";
+    repo = "conda-index";
+    tag = version;
+    hash = "sha256-ATM6cQ6JpHAAOxUwikuRtUF5yfPe4xn1leGgSNX4LN8=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+  dependencies = [
+    conda-package-streaming
+    filelock
+    jinja2
+    ruamel-yaml
+    zstandard
+    click
+    msgpack
+  ];
+  # TODO: Do pytest in passthru.tests (circular dependency w/ conda-build)
+  # nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "conda_index" ];
+
+  meta = {
+    description = "Create channels from collections of packages";
+    homepage = "https://conda.github.io/conda-index/";
+    changelog = "https://conda.github.io/conda-index/changelog.html";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 549164b093ad..a6252098491b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2837,6 +2837,8 @@ self: super: with self; {
 
   conda = callPackage ../development/python-modules/conda { };
 
+  conda-index = callPackage ../development/python-modules/conda-index { };
+
   conda-inject = callPackage ../development/python-modules/conda-inject { };
 
   conda-libmamba-solver = callPackage ../development/python-modules/conda-libmamba-solver { };
