From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python312Packages.shiny: init at 0.10.2
Date: Sun, 02 Jun 2024 14:24:50 +0000
Message-ID: <316678.patch.ea4f844ae6cd@nixpkgs.nixlore.dev>
In-Reply-To: <316678@nixpkgs.nixlore.dev>
References: <316678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316678/commits/ea4f844ae6cd24f8fab6822fd24100e3a7b923d0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiny/default.nix          | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/shiny/default.nix

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
new file mode 100644
index 000000000000..d99011969ecf
--- /dev/null
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  appdirs,
+  asgiref,
+  click,
+  coverage,
+  fetchFromGitHub,
+  htmltools,
+  linkify-it-py,
+  markdown-it-py,
+  mdit-py-plugins,
+  packaging,
+  pandas,
+  playwright,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-playwright,
+  pytest-rerunfailures,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  python-multipart,
+  questionary,
+  setuptools,
+  starlette,
+  typing-extensions,
+  uvicorn,
+  watchfiles,
+  websockets,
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
+  nativeBuildInputs = [ setuptools ];
+
+  dependencies = [
+    appdirs
+    asgiref
+    click
+    htmltools
+    linkify-it-py
+    markdown-it-py
+    mdit-py-plugins
+    packaging
+    python-multipart
+    questionary
+    starlette
+    typing-extensions
+    uvicorn
+    watchfiles
+    websockets
+  ];
+
+  nativeCheckInputs = [
+    coverage
+    pandas
+    playwright
+    pytest-asyncio
+    pytest-cov
+    pytest-playwright
+    pytest-rerunfailures
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "shiny" ];
+
+  meta = {
+    description = "Shiny for Python";
+    homepage = "https://github.com/posit-dev/py-shiny";
+    changelog = "https://github.com/posit-dev/py-shiny/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "shiny";
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d3cf17bddb5..78b555c30e98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13914,6 +13914,8 @@ self: super: with self; {
 
   shimmy = callPackage ../development/python-modules/shimmy { };
 
+  shiny = callPackage ../development/python-modules/shiny { };
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
