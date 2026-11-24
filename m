From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sphinx-lint: init at 1.0.2
Date: Tue, 24 Nov 2026 23:15:03 +0000
Message-ID: <592731.patch.4b0af5eb0505@nixpkgs.nixlore.dev>
In-Reply-To: <592731@nixpkgs.nixlore.dev>
References: <592731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592731/commits/4b0af5eb05054a917e53841b83c4a1754dc9bf95
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-lint/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-lint/default.nix

diff --git a/pkgs/development/python-modules/sphinx-lint/default.nix b/pkgs/development/python-modules/sphinx-lint/default.nix
new file mode 100644
index 000000000000..fe1428b4711e
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-lint/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  polib,
+  regex,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sphinx-lint";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "sphinx-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cg/14asXB1ivKSoGuLghne7kmQiXuimYTUqmdVqba6M=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    polib
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "sphinxlint" ];
+
+  meta = {
+    description = "Check for stylistic and formal issues in .rst and .py files included in the documentation";
+    homepage = "https://github.com/sphinx-contrib/sphinx-lint";
+    changelog = "https://github.com/sphinx-contrib/sphinx-lint/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "sphinx-lint";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 656f9a5ab5f3..b6ec9c847fc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20087,6 +20087,8 @@ self: super: with self; {
     callPackage ../development/python-modules/sphinx-last-updated-by-git
       { };
 
+  sphinx-lint = callPackage ../development/python-modules/sphinx-lint { };
+
   sphinx-llm = callPackage ../development/python-modules/sphinx-llm { };
 
   sphinx-llms-txt = callPackage ../development/python-modules/sphinx-llms-txt { };
