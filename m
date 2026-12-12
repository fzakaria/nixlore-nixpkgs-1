From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlint: use python3Packages.gitlint-core
Date: Sat, 12 Dec 2026 13:23:36 +0000
Message-ID: <601346.patch.7a41513ac62d@nixpkgs.nixlore.dev>
In-Reply-To: <601346@nixpkgs.nixlore.dev>
References: <601346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601346/commits/7a41513ac62dcb9f5a144c15e422bd8a67fa1504
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/gitlint/package.nix | 62 +----------------------------
 1 file changed, 2 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/gi/gitlint/package.nix b/pkgs/by-name/gi/gitlint/package.nix
index c40e0448105d..068ff804d951 100644
--- a/pkgs/by-name/gi/gitlint/package.nix
+++ b/pkgs/by-name/gi/gitlint/package.nix
@@ -1,61 +1,3 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  gitMinimal,
-  versionCheckHook,
-  nix-update-script,
-}:
+{ python3Packages }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "gitlint";
-  version = "0.19.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jorisroovers";
-    repo = "gitlint";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4SGkkC4LjZXTDXwK6jMOIKXR1qX76CasOwSqv8XUrjs=";
-  };
-
-  # Upstream split the project into gitlint and gitlint-core to
-  # simplify the dependency handling
-  sourceRoot = "${finalAttrs.src.name}/gitlint-core";
-
-  build-system = with python3Packages; [
-    hatch-vcs
-    hatchling
-  ];
-
-  dependencies = with python3Packages; [
-    arrow
-    click
-    sh
-  ];
-
-  nativeCheckInputs = [
-    gitMinimal
-    python3Packages.pytestCheckHook
-    versionCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "gitlint"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Linting for your git commit messages";
-    homepage = "https://jorisroovers.com/gitlint/";
-    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ethancedwards8
-      fab
-      matthiasbeyer
-    ];
-    mainProgram = "gitlint";
-  };
-})
+python3Packages.toPythonApplication python3Packages.gitlint-core
