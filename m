From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.bump-my-version: init at 1.0.2
Date: Wed, 26 Mar 2025 21:08:51 +0000
Message-ID: <393510.patch.15d15f60152e@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/15d15f60152e9da6c2443d6c2607a3aad8dd1f2f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7878586fecc7af2a8ed838e43b27d8c88edde78)
---
 pkgs/by-name/bu/bump-my-version/package.nix   |   1 +
 .../bump-my-version/default.nix               | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/bu/bump-my-version/package.nix
 create mode 100644 pkgs/development/python-modules/bump-my-version/default.nix

diff --git a/pkgs/by-name/bu/bump-my-version/package.nix b/pkgs/by-name/bu/bump-my-version/package.nix
new file mode 100644
index 000000000000..5c20bae0a3bb
--- /dev/null
+++ b/pkgs/by-name/bu/bump-my-version/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication bump-my-version
diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
new file mode 100644
index 000000000000..3f5b01f8096b
--- /dev/null
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  click,
+  httpx,
+  pydantic,
+  pydantic-settings,
+  questionary,
+  rich-click,
+  rich,
+  tomlkit,
+  wcmatch,
+
+  # test
+  gitMinimal,
+  freezegun,
+  pre-commit,
+  pytest-cov,
+  pytest-localserver,
+  pytest-mock,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "bump-my-version";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "callowayproject";
+    repo = "bump-my-version";
+    tag = version;
+    hash = "sha256-V5eFh2ne7ivtTH46QAxG0YPE0JN/W7Dt2fbf085hBVM=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  # Added when backported to 24.11 as httpx is older than on master.
+  pythonRelaxDeps = [
+    "httpx"
+  ];
+
+  dependencies = [
+    click
+    httpx
+    pydantic
+    pydantic-settings
+    questionary
+    rich-click
+    rich
+    tomlkit
+    wcmatch
+  ];
+
+  env = {
+    GIT_AUTHOR_NAME = "test";
+    GIT_COMMITTER_NAME = "test";
+    GIT_AUTHOR_EMAIL = "test@example.com";
+    GIT_COMMITTER_EMAIL = "test@example.com";
+  };
+
+  nativeCheckInputs = [
+    gitMinimal
+    freezegun
+    pre-commit
+    pytest-cov
+    pytest-localserver
+    pytest-mock
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "bumpversion" ];
+
+  meta = {
+    description = "Small command line tool to update version";
+    longDescription = ''
+      This is a maintained refactor of the bump2version fork of the
+      excellent bumpversion project. This is a small command line tool to
+      simplify releasing software by updating all version strings in your source code
+      by the correct increment and optionally commit and tag the changes.
+    '';
+    homepage = "https://github.com/callowayproject/bump-my-version";
+    changelog = "https://github.com/callowayproject/bump-my-version/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daspk04 ];
+    mainProgram = "bump-my-version";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e34ab26bf384..cf0b782e60fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1942,6 +1942,8 @@ self: super: with self; {
 
   bump2version = callPackage ../development/python-modules/bump2version { };
 
+  bump-my-version = callPackage ../development/python-modules/bump-my-version { };
+
   bumpfontversion = callPackage ../development/python-modules/bumpfontversion { };
 
   bumps = callPackage ../development/python-modules/bumps { };
