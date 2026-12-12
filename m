From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gitlint-core: init at 0.19.1
Date: Sat, 12 Dec 2026 13:23:35 +0000
Message-ID: <601346.patch.39069babfddb@nixpkgs.nixlore.dev>
In-Reply-To: <601346@nixpkgs.nixlore.dev>
References: <601346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601346/commits/39069babfddb604bc163b42d24dff518ea1e1ff4
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zephyr lists gitlint-core in its Python requirements. Environments that
are built with python3.withPackages need it as a Python package.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/gitlint-core/default.nix   | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/gitlint-core/default.nix

diff --git a/pkgs/development/python-modules/gitlint-core/default.nix b/pkgs/development/python-modules/gitlint-core/default.nix
new file mode 100644
index 000000000000..8c8c92957058
--- /dev/null
+++ b/pkgs/development/python-modules/gitlint-core/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  arrow,
+  click,
+  sh,
+  pytestCheckHook,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gitlint-core";
+  version = "0.19.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jorisroovers";
+    repo = "gitlint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4SGkkC4LjZXTDXwK6jMOIKXR1qX76CasOwSqv8XUrjs=";
+  };
+
+  # Upstream split the project into gitlint and gitlint-core to
+  # simplify the dependency handling
+  sourceRoot = "${finalAttrs.src.name}/gitlint-core";
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    arrow
+    click
+    sh
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "gitlint"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linting for your git commit messages";
+    homepage = "https://jorisroovers.com/gitlint/";
+    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      fab
+      matthiasbeyer
+    ];
+    mainProgram = "gitlint";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..99fc980a3500 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7075,6 +7075,8 @@ self: super: with self; {
 
   gitlike-commands = callPackage ../development/python-modules/gitlike-commands { };
 
+  gitlint-core = callPackage ../development/python-modules/gitlint-core { };
+
   gitpython = callPackage ../development/python-modules/gitpython { };
 
   giturlparse = callPackage ../development/python-modules/giturlparse { };
