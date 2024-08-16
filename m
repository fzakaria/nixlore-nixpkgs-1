From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ruff-lsp: move to pkgs/by-name and use buildPythonApplication
Date: Fri, 16 Aug 2024 23:36:22 +0000
Message-ID: <335267.patch.821467f51f7b@nixpkgs.nixlore.dev>
In-Reply-To: <335267@nixpkgs.nixlore.dev>
References: <335267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335267/commits/821467f51f7b46af19bf946dc68e772719d48406
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruff-lsp/package.nix          | 65 ++++++++++++++++
 .../language-servers/ruff-lsp/default.nix     | 74 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/ru/ruff-lsp/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/ruff-lsp/default.nix

diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix
new file mode 100644
index 000000000000..1fd432a7bb04
--- /dev/null
+++ b/pkgs/by-name/ru/ruff-lsp/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, python3
+, fetchFromGitHub
+, ruff
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ruff-lsp";
+  version = "0.0.54";
+  pyproject = true;
+  disabled = python3.pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "astral-sh";
+    repo = "ruff-lsp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-VSuEjrRiHWA78DWQgbj0D+GFjhXrREUOHUcQpFqflcw=";
+  };
+
+  postPatch = ''
+    # ruff binary added to PATH in wrapper so it's not needed
+    sed -i '/"ruff>=/d' pyproject.toml
+  '';
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    packaging
+    pygls
+    lsprotocol
+    typing-extensions
+  ];
+
+  # fails in linux sandbox
+  doCheck = stdenv.isDarwin;
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    pytest-asyncio
+    python-lsp-jsonrpc
+    ruff
+  ];
+
+  makeWrapperArgs = [
+    # prefer ruff from user's PATH, that's usually desired behavior
+    "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
+
+    # Unset ambient PYTHONPATH in the wrapper, so ruff-lsp only ever runs with
+    # its own, isolated set of dependencies. This works because the correct
+    # PYTHONPATH is set in the Python script, which runs after the wrapper.
+    "--unset PYTHONPATH"
+  ];
+
+  meta = {
+    changelog = "https://github.com/astral-sh/ruff-lsp/releases/tag/v${version}";
+    description = "Language Server Protocol implementation for Ruff";
+    homepage = "https://github.com/astral-sh/ruff-lsp";
+    license = lib.licenses.mit;
+    mainProgram = "ruff-lsp";
+    maintainers = with lib.maintainers; [ figsoda kalekseev ];
+  };
+}
diff --git a/pkgs/development/tools/language-servers/ruff-lsp/default.nix b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
deleted file mode 100644
index be327cae1ba0..000000000000
--- a/pkgs/development/tools/language-servers/ruff-lsp/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib
-, stdenv
-, pythonOlder
-, buildPythonPackage
-, fetchFromGitHub
-, ruff
-, pygls
-, lsprotocol
-, hatchling
-, typing-extensions
-, packaging
-, pytestCheckHook
-, python-lsp-jsonrpc
-, pytest-asyncio
-}:
-
-buildPythonPackage rec {
-  pname = "ruff-lsp";
-  version = "0.0.54";
-  pyproject = true;
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "astral-sh";
-    repo = "ruff-lsp";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-VSuEjrRiHWA78DWQgbj0D+GFjhXrREUOHUcQpFqflcw=";
-  };
-
-  postPatch = ''
-    # ruff binary added to PATH in wrapper so it's not needed
-    sed -i '/"ruff>=/d' pyproject.toml
-  '';
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    packaging
-    pygls
-    lsprotocol
-    typing-extensions
-  ];
-
-  # fails in linux sandbox
-  doCheck = stdenv.isDarwin;
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    python-lsp-jsonrpc
-    ruff
-  ];
-
-  makeWrapperArgs = [
-    # prefer ruff from user's PATH, that's usually desired behavior
-    "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
-
-    # Unset ambient PYTHONPATH in the wrapper, so ruff-lsp only ever runs with
-    # its own, isolated set of dependencies. This works because the correct
-    # PYTHONPATH is set in the Python script, which runs after the wrapper.
-    "--unset PYTHONPATH"
-  ];
-
-  meta = {
-    changelog = "https://github.com/astral-sh/ruff-lsp/releases/tag/v${version}";
-    description = "Language Server Protocol implementation for Ruff";
-    homepage = "https://github.com/astral-sh/ruff-lsp";
-    license = lib.licenses.mit;
-    mainProgram = "ruff-lsp";
-    maintainers = with lib.maintainers; [ figsoda kalekseev ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c26167e3528..6b9a2264293d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17382,8 +17382,6 @@ with pkgs;
 
   postgres-lsp = callPackage ../development/tools/language-servers/postgres-lsp { };
 
-  ruff-lsp = python3Packages.callPackage ../development/tools/language-servers/ruff-lsp { };
-
   rune-languageserver = callPackage ../development/tools/language-servers/rune-languageserver { };
 
   svls = callPackage ../development/tools/language-servers/svls { };
