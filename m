From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.validator-collection: remove unused inputs
Date: Sat, 31 May 2025 02:14:37 +0000
Message-ID: <412553.patch.63f12ff91b6d@nixpkgs.nixlore.dev>
In-Reply-To: <412553@nixpkgs.nixlore.dev>
References: <412553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412553/commits/63f12ff91b6dd00645b096eabb4c7b95fc40801c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just wow
---
 .../validator-collection/default.nix          | 107 ++----------------
 1 file changed, 7 insertions(+), 100 deletions(-)

diff --git a/pkgs/development/python-modules/validator-collection/default.nix b/pkgs/development/python-modules/validator-collection/default.nix
index 19ed6d8df010..f21a13bc81de 100644
--- a/pkgs/development/python-modules/validator-collection/default.nix
+++ b/pkgs/development/python-modules/validator-collection/default.nix
@@ -3,58 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  alabaster,
-  attrs,
-  babel,
-  certifi,
-  cffi,
-  chardet,
-  colorama,
-  coverage,
-  docutils,
-  filelock,
-  html5lib,
-  idna,
-  imagesize,
-  isort,
-  jinja2,
+  simplejson,
   jsonschema,
-  lazy-object-proxy,
-  markupsafe,
-  mccabe,
-  more-itertools,
-  packaging,
-  pkginfo,
-  pluggy,
-  py,
-  py-cpuinfo,
-  pycparser,
   pyfakefs,
-  pygments,
-  pyparsing,
-  pytest,
-  pytest-benchmark,
-  pytest-cov-stub,
-  pytz,
-  readme-renderer,
-  requests,
-  requests-toolbelt,
-  restview,
-  six,
-  snowballstemmer,
-  sphinx,
-  sphinx-rtd-theme,
-  sphinx-tabs,
-  sphinxcontrib-websupport,
-  toml,
   pytestCheckHook,
-  tox,
-  tqdm,
-  twine,
-  urllib3,
-  virtualenv,
-  webencodings,
-  wrapt,
   pythonOlder,
 }:
 
@@ -74,61 +26,16 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  # listed in setup.py, the requirements.txt is _full_ of dev junk
   dependencies = [
-    alabaster
-    attrs
-    babel
-    certifi
-    cffi
-    chardet
-    colorama
-    coverage
-    docutils
-    filelock
-    html5lib
-    idna
-    imagesize
-    isort
-    jinja2
     jsonschema
-    lazy-object-proxy
-    markupsafe
-    mccabe
-    more-itertools
-    packaging
-    pkginfo
-    pluggy
-    py
-    py-cpuinfo
-    pycparser
-    pyfakefs
-    pygments
-    pyparsing
-    pytest
-    pytest-benchmark
-    pytest-cov-stub
-    pytz
-    readme-renderer
-    requests
-    requests-toolbelt
-    restview
-    six
-    snowballstemmer
-    sphinx
-    sphinx-rtd-theme
-    sphinx-tabs
-    sphinxcontrib-websupport
-    toml
-    tox
-    tqdm
-    twine
-    urllib3
-    virtualenv
-    webencodings
-    wrapt
+    simplejson # optional but preferred
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyfakefs
+  ];
 
   pythonImportsCheck = [ "validator_collection" ];
 
