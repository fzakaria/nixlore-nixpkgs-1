From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitingest: init at 0.1.3
Date: Sun, 23 Feb 2025 16:06:59 +0000
Message-ID: <384545.patch.79e123fe7520@nixpkgs.nixlore.dev>
In-Reply-To: <384545@nixpkgs.nixlore.dev>
References: <384545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384545/commits/79e123fe7520caa1af35f47ac7cf3b557e322671
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitingest/package.nix         |  3 +
 .../python-modules/gitingest/default.nix      | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitingest/package.nix
 create mode 100644 pkgs/development/python-modules/gitingest/default.nix

diff --git a/pkgs/by-name/gi/gitingest/package.nix b/pkgs/by-name/gi/gitingest/package.nix
new file mode 100644
index 000000000000..5730bfd6d303
--- /dev/null
+++ b/pkgs/by-name/gi/gitingest/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.gitingest
diff --git a/pkgs/development/python-modules/gitingest/default.nix b/pkgs/development/python-modules/gitingest/default.nix
new file mode 100644
index 000000000000..a7159ad43be9
--- /dev/null
+++ b/pkgs/development/python-modules/gitingest/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # Dependencies
+  setuptools,
+  click,
+  fastapi,
+  python-dotenv,
+  slowapi,
+  starlette,
+  tiktoken,
+  tomli,
+  uvicorn,
+
+  # Tests
+  httpx,
+  jinja2,
+  pytestCheckHook,
+  python-multipart,
+}:
+
+buildPythonPackage rec {
+  pname = "gitingest";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cyclotruc";
+    repo = "gitingest";
+    tag = "v${version}";
+    hash = "sha256-RGrenW0modLH9h5pQOexPvEDQ9Bczoj1qInYmgUoGdo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "fastapi"
+  ];
+
+  dependencies = [
+    click
+    fastapi
+    python-dotenv
+    slowapi
+    starlette
+    tiktoken
+    tomli
+    uvicorn
+  ];
+
+  pythonImportsCheck = [
+    "gitingest"
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    jinja2
+    pytestCheckHook
+    python-multipart
+  ];
+
+  disabledTests = [
+    # Tests require network
+    "test_cli_with_default_options"
+    "test_cli_with_options"
+    "test_run_ingest_query"
+  ];
+
+  meta = {
+    changelog = "https://github.com/cyclotruc/gitingest/releases/tag/v${version}";
+    description = "Replace 'hub' with 'ingest' in any github url to get a prompt-friendly extract of a codebase";
+    homepage = "https://github.com/cyclotruc/gitingest";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "gitingest";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92354144aa2f..bb799022cbba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5352,6 +5352,8 @@ self: super: with self; {
 
   github3-py = callPackage ../development/python-modules/github3-py { };
 
+  gitingest = callPackage ../development/python-modules/gitingest { };
+
   gitignore-parser = callPackage ../development/python-modules/gitignore-parser { };
 
   gitlike-commands = callPackage ../development/python-modules/gitlike-commands { };
