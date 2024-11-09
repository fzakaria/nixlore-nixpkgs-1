From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] darker: init at 2.1.1
Date: Sat, 09 Nov 2024 20:02:22 +0000
Message-ID: <354836.patch.2937b046dd1a@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/2937b046dd1a44d02bdfa3d5c5b9ad3bf4e14187
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darker/package.nix            |  1 +
 .../python-modules/darker/default.nix         | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/da/darker/package.nix
 create mode 100644 pkgs/development/python-modules/darker/default.nix

diff --git a/pkgs/by-name/da/darker/package.nix b/pkgs/by-name/da/darker/package.nix
new file mode 100644
index 000000000000..ba3148357026
--- /dev/null
+++ b/pkgs/by-name/da/darker/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.darker
diff --git a/pkgs/development/python-modules/darker/default.nix b/pkgs/development/python-modules/darker/default.nix
new file mode 100644
index 000000000000..325bb344ddb1
--- /dev/null
+++ b/pkgs/development/python-modules/darker/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  setuptools,
+  black,
+  darkgraylib,
+  graylint,
+  toml,
+  typing-extensions,
+  flynt,
+  isort,
+  pygments,
+  pytestCheckHook,
+  pytest-kwparametrize,
+  pip-requirements-parser,
+  regex,
+  gitMinimal,
+}:
+
+buildPythonPackage rec {
+  pname = "darker";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "darker";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uh9PUuEO9XpDcbSwhCz6evAP6KUfgU2j3JH8aW8rHek=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      name = "darkgraylib-2.0.0-fix.patch";
+      url = "https://github.com/akaihola/darker/commit/cc96c66cab8e7887f462d274784e1126feb02a99.patch?full_index=1";
+      hash = "sha256-EIupMBohSPgFFQNyt7o0enOpyhkWHlXTEPpCvCyLOwA=";
+    })
+  ];
+
+  pythonRelaxDeps = [
+    "darkgraylib"
+    "graylint"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    black
+    darkgraylib
+    graylint
+    toml
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    flynt = [ flynt ];
+    isort = [ isort ];
+    color = [ pygments ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-kwparametrize
+    regex
+    pip-requirements-parser
+    flynt
+    isort
+    pygments
+    gitMinimal
+  ];
+
+  disabledTests = [
+    # Always fails because it doesn't account for nix-injected shell variables
+    "test_git_exists_in_revision_git_call"
+    # argparse.ArgumentError: the following arguments are required: PATH
+    "test_main_stdin_filename"
+  ];
+
+  pythonImportsCheck = [ "darker" ];
+
+  meta = {
+    changelog = "https://github.com/akaihola/darker/releases/tag/v${version}";
+    description = "Apply Black formatting only in regions changed since last commit";
+    homepage = "https://github.com/akaihola/darker";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "darker";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16946c9d86e6..1503e3ff24a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2910,6 +2910,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darker = callPackage ../development/python-modules/darker { };
+
   darkgraylib = callPackage ../development/python-modules/darkgraylib { };
 
   dasbus = callPackage ../development/python-modules/dasbus { };
