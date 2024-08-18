From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sismic: init at 1.6.6
Date: Sun, 18 Aug 2024 09:12:27 +0000
Message-ID: <335556.patch.15ef46e148d0@nixpkgs.nixlore.dev>
In-Reply-To: <335556@nixpkgs.nixlore.dev>
References: <335556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335556/commits/15ef46e148d036bc1e131a1ff7c81031d5c4a6d0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sismic/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/sismic/default.nix

diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
new file mode 100644
index 000000000000..8128e5490d29
--- /dev/null
+++ b/pkgs/development/python-modules/sismic/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  behave,
+  ruamel-yaml,
+  schema,
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+let
+  version = "1.6.6";
+in
+buildPythonPackage {
+  pname = "sismic";
+  inherit version;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "AlexandreDecan";
+    repo = "sismic";
+    rev = "refs/tags/${version}";
+    hash = "sha256-MvJyyERH0l5547cVmpxnHXRf9q1ylK9/ZfyLYBQfsbY=";
+  };
+
+  pythonRelaxDeps = [ "behave" ];
+
+  dependencies = [
+    behave
+    ruamel-yaml
+    schema
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [ "sismic" ];
+
+  pytestFlagsArray = [ "tests/" ];
+
+  disabledTests = [
+    # Time related tests, might lead to flaky tests on slow/busy machines
+    "test_clock"
+  ];
+
+  meta = {
+    changelog = "https://github.com/AlexandreDecan/sismic/releases/tag/${version}";
+    description = "Sismic Interactive Statechart Model Interpreter and Checker";
+    homepage = "https://github.com/AlexandreDecan/sismic";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2f6d1e2f34a..42981a59f9b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14484,6 +14484,8 @@ self: super: with self; {
 
   sipyco = callPackage ../development/python-modules/sipyco { };
 
+  sismic = callPackage ../development/python-modules/sismic { };
+
   sisyphus-control = callPackage ../development/python-modules/sisyphus-control { };
 
   siuba = callPackage ../development/python-modules/siuba { };
