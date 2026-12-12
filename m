From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcovr: use python3Packages.gcovr
Date: Sat, 12 Dec 2026 17:32:30 +0000
Message-ID: <601435.patch.10b6c61a6350@nixpkgs.nixlore.dev>
In-Reply-To: <601435@nixpkgs.nixlore.dev>
References: <601435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601435/commits/10b6c61a635074a89b9ccf467069631cc30101cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit ecccb856727e2582218bad3af4ee2e048f32419a)
---
 pkgs/by-name/gc/gcovr/package.nix | 84 +------------------------------
 1 file changed, 2 insertions(+), 82 deletions(-)

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
index 13c1a542e91c..969f529b510d 100644
--- a/pkgs/by-name/gc/gcovr/package.nix
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -1,83 +1,3 @@
-{
-  stdenv,
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  writableTmpDirAsHomeHook,
-  gitMinimal,
-}:
+{ python3Packages }:
 
-python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "gcovr";
-  version = "8.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "gcovr";
-    repo = "gcovr";
-    tag = finalAttrs.version;
-    hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
-  };
-
-  build-system = with python3Packages; [
-    hatchling
-    hatch-fancy-pypi-readme
-    hatch-vcs
-  ];
-
-  # pythonRelaxDeps do not work on pyproject.toml
-  preBuild = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling"
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
-  '';
-
-  dependencies = with python3Packages; [
-    colorlog
-    jinja2
-    lxml
-    pygments
-  ];
-
-  pythonImportsCheck = [
-    "gcovr"
-    "gcovr.configuration"
-  ];
-
-  preCheck = ''
-    rm -rf src # this causes some pycache issues
-    rm -rf admin/bump_version.py
-    export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
-  '';
-
-  nativeCheckInputs = with python3Packages; [
-    writableTmpDirAsHomeHook
-    pytestCheckHook
-    pytest-timeout
-    yaxmldiff
-    nox
-    requests
-    gitMinimal
-  ];
-
-  disabledTests = [
-    # too fragile
-    "test_build"
-    "test_example"
-    # assert 40 == 30 on log levels
-    "test_multiple_output_formats_to_stdout"
-    "test_multiple_output_formats_to_stdout_1"
-  ];
-
-  meta = {
-    description = "Python script for summarizing gcov data";
-    homepage = "https://www.gcovr.com/";
-    changelog = "https://github.com/gcovr/gcovr/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
-    license = lib.licenses.bsd0;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    mainProgram = "gcovr";
-  };
-})
+python3Packages.toPythonApplication python3Packages.gcovr
