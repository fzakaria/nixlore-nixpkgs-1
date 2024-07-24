From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python312Packages.craft-application-1: drop
Date: Wed, 24 Jul 2024 14:33:51 +0000
Message-ID: <329667.patch.ca44a00186cd@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/ca44a00186cd85f2b448da7945c8c055376d3f1b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../craft-application-1/default.nix           | 80 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 82 deletions(-)
 delete mode 100644 pkgs/development/python-modules/craft-application-1/default.nix

diff --git a/pkgs/development/python-modules/craft-application-1/default.nix b/pkgs/development/python-modules/craft-application-1/default.nix
deleted file mode 100644
index 32d3c0d521ac..000000000000
--- a/pkgs/development/python-modules/craft-application-1/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nix-update-script,
-  craft-cli,
-  craft-parts,
-  craft-providers,
-  pydantic-yaml,
-  pyyaml,
-  setuptools,
-  setuptools-scm,
-  pytestCheckHook,
-  pytest-check,
-  pytest-mock,
-  hypothesis,
-}:
-
-buildPythonPackage rec {
-  pname = "craft-application-1";
-  version = "1.2.1";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "canonical";
-    repo = "craft-application";
-    rev = "refs/tags/${version}";
-    hash = "sha256-CXZEWVoE66dlQJp4G8tinufjyaDJaH1Muxz/qd/81oA=";
-  };
-
-  postPatch = ''
-    substituteInPlace craft_application/__init__.py \
-      --replace-fail "dev" "${version}"
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==67.7.2" "setuptools"
-  '';
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = [
-    craft-cli
-    craft-parts
-    craft-providers
-    pydantic-yaml
-    pyyaml
-  ];
-
-  pythonImportsCheck = [ "craft_application" ];
-
-  nativeCheckInputs = [
-    hypothesis
-    pytest-check
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  pytestFlagsArray = [ "tests/unit" ];
-
-  disabledTests = [ "test_to_yaml_file" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Basis for Canonical craft applications";
-    homepage = "https://github.com/canonical/craft-application";
-    changelog = "https://github.com/canonical/craft-application/releases/tag/${version}";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ jnsgruk ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 575e20694b36..ca02e8cb7141 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2557,8 +2557,6 @@ self: super: with self; {
 
   cpyparsing = callPackage ../development/python-modules/cpyparsing { };
 
-  craft-application-1 = callPackage ../development/python-modules/craft-application-1 { };
-
   craft-application = callPackage ../development/python-modules/craft-application { };
 
   craft-archives = callPackage ../development/python-modules/craft-archives { };
