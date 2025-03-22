From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: init at 1.0.2
Date: Sat, 22 Mar 2025 09:20:59 +0000
Message-ID: <392040.patch.f7878586fecc@nixpkgs.nixlore.dev>
In-Reply-To: <392040@nixpkgs.nixlore.dev>
References: <392040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392040/commits/f7878586fecc7af2a8ed838e43b27d8c88edde78
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bump-my-version/package.nix   |  1 +
 .../bump-my-version/default.nix               | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 102 insertions(+)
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
index 000000000000..afed2a855c33
--- /dev/null
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -0,0 +1,99 @@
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
index 26581cde0bc4..58fddc65e518 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2010,6 +2010,8 @@ self: super: with self; {
 
   bump2version = callPackage ../development/python-modules/bump2version { };
 
+  bump-my-version = callPackage ../development/python-modules/bump-my-version { };
+
   bumpfontversion = callPackage ../development/python-modules/bumpfontversion { };
 
   bumps = callPackage ../development/python-modules/bumps { };
