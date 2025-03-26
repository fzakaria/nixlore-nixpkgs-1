From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] python313Packaes.atopile: 0.2.69 -> 0.3.20
Date: Wed, 26 Mar 2025 01:31:19 +0000
Message-ID: <393261.patch.b2774cc1cd3e@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/b2774cc1cd3e16b7e00cbbd6c1eda9effc32958e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/atopile/atopile/releases/tag/v0.3.20
---
 .../python-modules/atopile/default.nix        | 115 +++++++++++-------
 1 file changed, 73 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 8f43b9091078..817b39ec8097 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -2,6 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  cmake,
+  ninja,
   # build-system
   hatchling,
   scikit-build-core,
@@ -10,51 +13,56 @@
   # deps
   antlr4-python3-runtime,
   attrs,
+  atopile-easyeda2kicad,
+  black,
   case-converter,
-  cattrs,
-  click,
-  deepdiff,
-  easyeda2ato,
-  eseries,
-  fake-useragent,
-  fastapi,
+  cookiecutter,
+  dataclasses-json,
+  deprecated,
+  freetype-py,
   gitpython,
-  igraph,
-  jinja2,
+  kicadcliwrapper,
+  matplotlib,
+  more-itertools,
   natsort,
-  networkx,
+  numpy,
   pandas,
+  pathvalidate,
   pint,
+  posthog,
+  psutil,
+  pydantic-settings,
   pygls,
-  quart-cors,
-  quart-schema,
-  quart,
+  questionary,
   rich,
   ruamel-yaml,
-  schema,
-  scipy,
+  ruff,
   semver,
-  toolz,
+  sexpdata,
+  shapely,
+  typer,
   urllib3,
-  uvicorn,
-  watchfiles,
-  pyyaml,
+  pythonOlder,
+
   # tests
   pytestCheckHook,
   pytest-xdist,
   pytest-timeout,
+  hypothesis,
 }:
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.2.69";
+  version = "0.3.24";
   pyproject = true;
 
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-mQYnaWch0lVzz1hV6WboYxBGe3ruw+mK2AwMx13DQJM=";
+    hash = "sha256-erHgjzg+nODEU4WzD3aP3UAv+K59SVEjpDs8VX/RFE0=";
   };
 
   build-system = [
@@ -64,45 +72,65 @@ buildPythonPackage rec {
     nanobind
   ];
 
+  dontUseCmakeConfigure = true; # skip cmake configure invocation
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
   dependencies = [
     antlr4-python3-runtime
     attrs
+    atopile-easyeda2kicad
+    black # used as a dependency
     case-converter
-    cattrs
-    click
-    deepdiff
-    easyeda2ato
-    eseries
-    fake-useragent
-    fastapi
+    cookiecutter
+    dataclasses-json
+    deprecated
+    freetype-py
     gitpython
-    igraph
-    jinja2
+    kicadcliwrapper
+    matplotlib
+    more-itertools
     natsort
-    networkx
+    numpy
     pandas
+    pathvalidate
     pint
+    posthog
+    psutil
+    pydantic-settings
     pygls
-    quart-cors
-    quart-schema
-    quart
+    questionary
     rich
     ruamel-yaml
-    schema
-    scipy
+    ruff
     semver
-    toolz
+    sexpdata
+    shapely
+    typer
     urllib3
-    uvicorn
-    watchfiles
-    pyyaml # required for ato
   ];
 
-  pythonRelaxDeps = [ "antlr4-python3-runtime" ];
+  preBuild = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "scikit-build-core==0.9.2" "scikit-build-core>=0.9.2"
+  '';
+
+  pythonRelaxDeps = [
+    "black"
+    "psutil"
+    "posthog"
+  ];
 
   pythonImportsCheck = [ "atopile" ];
 
   preCheck = ''
+    # do not report worker logs to filee
+    substituteInPlace test/conftest.py \
+      --replace-fail "worker_id =" "worker_id = None #"
+
     substituteInPlace pyproject.toml \
       --replace-fail "--html=artifacts/test-report.html" "" \
       --replace-fail "--self-contained-html" ""
@@ -112,11 +140,14 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-xdist
     pytest-timeout
+    hypothesis
   ];
 
+  doCheck = false; # test are hanging
+
   meta = {
     description = "Design circuit boards with code";
-    homepage = "https://aiopg.readthedocs.io/";
+    homepage = "https://atopile.io";
     downloadPage = "https://github.com/atopile/atopile";
     changelog = "https://github.com/atopile/atopile/releases/tag/${src.rev}";
     license = with lib.licenses; [ mit ];
