From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.datamodel-code-generator: init at 0.26.3
Date: Fri, 29 Nov 2024 05:11:30 +0000
Message-ID: <360048.patch.c565fb8b9b43@nixpkgs.nixlore.dev>
In-Reply-To: <360048@nixpkgs.nixlore.dev>
References: <360048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360048/commits/c565fb8b9b43cbce76fa7609deb8b942d303d4b8
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../datamodel-code-generator/default.nix      | 134 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/development/python-modules/datamodel-code-generator/default.nix

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
new file mode 100644
index 000000000000..6396fc7e30dd
--- /dev/null
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pythonOlder,
+  gitUpdater,
+
+  # dependencies
+  argcomplete,
+  black,
+  freezegun,
+  genson,
+  graphql-core,
+  httpx,
+  inflect,
+  isort,
+  jinja2,
+  mypy,
+  openapi-spec-validator,
+  packaging,
+  prance,
+  pre-commit,
+  pydantic,
+  pysnooper,
+  pytest,
+  pytest-benchmark,
+  # pytest-codspeed,
+  pytest-cov,
+  pytest-mock,
+  pytest-xdist,
+  pyyaml,
+  ruff,
+  ruff-lsp,
+  # types-Jinja2,
+  types-pyyaml,
+  types-setuptools,
+  types-toml,
+
+  # build-system
+  poetry-core,
+  poetry-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "datamodel-code-generator";
+  version = "0.26.3";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "koxudaxi";
+    repo = "datamodel-code-generator";
+    rev = "refs/tags/${version}";
+    hash = "sha256-s4m5/rAL7xuXJwEUyJjhS072QGZ+qHgz7bnATS3m/4I=";
+  };
+
+  dependencies = [
+    pydantic
+    argcomplete
+    jinja2
+    inflect
+    black
+    isort
+    genson
+    packaging
+    pyyaml
+  ] ++ pydantic.optional-dependencies.email;
+
+  optional-dependencies = {
+    dev = [
+      pytest
+      pytest-benchmark
+      pytest-cov
+      pytest-mock
+      mypy
+      black
+      freezegun
+      # types-Jinja2
+      types-pyyaml
+      types-toml
+      types-setuptools
+      pydantic
+      httpx
+      pysnooper
+      ruff
+      ruff-lsp
+      pre-commit
+      pytest-xdist
+      prance
+      openapi-spec-validator
+      # pytest-codspeed
+    ];
+
+    http = [ httpx ];
+
+    graphql = [ graphql-core ];
+
+    debug = [ pysnooper ];
+
+    validation = [
+      prance
+      openapi-spec-validator
+    ];
+  };
+
+  pythonRelaxDeps = [
+    "inflect"
+  ];
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "datamodel_code_generator" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Creates pydantic v1 and v2 model, dataclasses.dataclass, typing.TypedDict and msgspec.Struct from an openapi file and others";
+    homepage = "https://github.com/koxudaxi/datamodel-code-generator/";
+    downloadPage = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6ce6906b494..cdcb65954d7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2943,6 +2943,8 @@ self: super: with self; {
 
   datalad-next = callPackage ../development/python-modules/datalad-next { };
 
+  datamodel-code-generator = callPackage ../development/python-modules/datamodel-code-generator { };
+
   datamodeldict = callPackage ../development/python-modules/datamodeldict { };
 
   datapoint = callPackage ../development/python-modules/datapoint { };
