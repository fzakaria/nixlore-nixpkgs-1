From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.atopile: init at 0.2.69
Date: Fri, 07 Mar 2025 16:59:55 +0000
Message-ID: <387962.patch.b0ddacd1e893@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962/commits/b0ddacd1e89340d714da4fb6bcd39afd0f021d31
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atopile/default.nix        | 126 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/development/python-modules/atopile/default.nix

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
new file mode 100644
index 000000000000..8f43b9091078
--- /dev/null
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  hatchling,
+  scikit-build-core,
+  hatch-vcs,
+  nanobind,
+  # deps
+  antlr4-python3-runtime,
+  attrs,
+  case-converter,
+  cattrs,
+  click,
+  deepdiff,
+  easyeda2ato,
+  eseries,
+  fake-useragent,
+  fastapi,
+  gitpython,
+  igraph,
+  jinja2,
+  natsort,
+  networkx,
+  pandas,
+  pint,
+  pygls,
+  quart-cors,
+  quart-schema,
+  quart,
+  rich,
+  ruamel-yaml,
+  schema,
+  scipy,
+  semver,
+  toolz,
+  urllib3,
+  uvicorn,
+  watchfiles,
+  pyyaml,
+  # tests
+  pytestCheckHook,
+  pytest-xdist,
+  pytest-timeout,
+}:
+
+buildPythonPackage rec {
+  pname = "atopile";
+  version = "0.2.69";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "atopile";
+    repo = "atopile";
+    tag = "v${version}";
+    hash = "sha256-mQYnaWch0lVzz1hV6WboYxBGe3ruw+mK2AwMx13DQJM=";
+  };
+
+  build-system = [
+    hatchling
+    scikit-build-core
+    hatch-vcs
+    nanobind
+  ];
+
+  dependencies = [
+    antlr4-python3-runtime
+    attrs
+    case-converter
+    cattrs
+    click
+    deepdiff
+    easyeda2ato
+    eseries
+    fake-useragent
+    fastapi
+    gitpython
+    igraph
+    jinja2
+    natsort
+    networkx
+    pandas
+    pint
+    pygls
+    quart-cors
+    quart-schema
+    quart
+    rich
+    ruamel-yaml
+    schema
+    scipy
+    semver
+    toolz
+    urllib3
+    uvicorn
+    watchfiles
+    pyyaml # required for ato
+  ];
+
+  pythonRelaxDeps = [ "antlr4-python3-runtime" ];
+
+  pythonImportsCheck = [ "atopile" ];
+
+  preCheck = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--html=artifacts/test-report.html" "" \
+      --replace-fail "--self-contained-html" ""
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    pytest-timeout
+  ];
+
+  meta = {
+    description = "Design circuit boards with code";
+    homepage = "https://aiopg.readthedocs.io/";
+    downloadPage = "https://github.com/atopile/atopile";
+    changelog = "https://github.com/atopile/atopile/releases/tag/${src.rev}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "ato";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cc830e269e8..190f650386c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -996,6 +996,8 @@ self: super: with self; {
 
   atomicwrites-homeassistant = callPackage ../development/python-modules/atomicwrites-homeassistant { };
 
+  atopile = callPackage ../development/python-modules/atopile { };
+
   atomman = callPackage ../development/python-modules/atomman { };
 
   atproto = callPackage ../development/python-modules/atproto { };
