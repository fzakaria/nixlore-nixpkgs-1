From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sphinx-lint: init at 1.0.2
Date: Sat, 12 Dec 2026 15:11:14 +0000
Message-ID: <601391.patch.acf03400035f@nixpkgs.nixlore.dev>
In-Reply-To: <601391@nixpkgs.nixlore.dev>
References: <601391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601391/commits/acf03400035fafbcf472b15b63eb33825ae2646a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b0af5eb05054a917e53841b83c4a1754dc9bf95)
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
index e745baeab28a..cb846372719e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19993,6 +19993,8 @@ self: super: with self; {
     callPackage ../development/python-modules/sphinx-last-updated-by-git
       { };
 
+  sphinx-lint = callPackage ../development/python-modules/sphinx-lint { };
+
   sphinx-llm = callPackage ../development/python-modules/sphinx-llm { };
 
   sphinx-llms-txt = callPackage ../development/python-modules/sphinx-llms-txt { };
