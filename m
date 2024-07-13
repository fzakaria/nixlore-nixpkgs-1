From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.shiny: init at 0.10.2
Date: Sat, 13 Jul 2024 20:36:55 +0000
Message-ID: <326910.patch.52764879d1ed@nixpkgs.nixlore.dev>
In-Reply-To: <326910@nixpkgs.nixlore.dev>
References: <326910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326910/commits/52764879d1ed2b3b645b06b8a35f01c83ce124ed
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiny/default.nix          | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/shiny/default.nix

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
new file mode 100644
index 000000000000..d22649c725ef
--- /dev/null
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  appdirs,
+  asgiref,
+  click,
+  htmltools,
+  linkify-it-py,
+  markdown-it-py,
+  mdit-py-plugins,
+  python-multipart,
+  questionary,
+  starlette,
+  uvicorn,
+  watchfiles,
+  websockets,
+
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-playwright,
+  pytest-xdist,
+  pytest-timeout,
+  pytest-rerunfailures,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "shiny";
+  version = "0.10.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "posit-dev";
+    repo = "py-shiny";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-s1j9bMAapO0iRXsuNxiwlNaVv2EoWcl9U7WnHwQe9n8=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    appdirs
+    asgiref
+    click
+    htmltools
+    linkify-it-py
+    markdown-it-py
+    mdit-py-plugins
+    python-multipart
+    questionary
+    starlette
+    uvicorn
+    watchfiles
+    websockets
+  ];
+
+  pythonImportsCheck = [ "shiny" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-playwright
+    pytest-xdist
+    pytest-timeout
+    pytest-rerunfailures
+    pandas
+  ];
+
+  meta = {
+    changelog = "https://github.com/posit-dev/py-shiny/blob/${src.rev}/CHANGELOG.md";
+    description = "Build fast, beautiful web applications in Python";
+    license = lib.licenses.mit;
+    homepage = "https://shiny.posit.co/py";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c4cc55a5389..c4297e5595d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14182,6 +14182,8 @@ self: super: with self; {
 
   shimmy = callPackage ../development/python-modules/shimmy { };
 
+  shiny = callPackage ../development/python-modules/shiny { };
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
