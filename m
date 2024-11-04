From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.great-expectations: init at 1.2.1
Date: Mon, 04 Nov 2024 17:57:46 +0000
Message-ID: <353677.patch.37226af6e86f@nixpkgs.nixlore.dev>
In-Reply-To: <353677@nixpkgs.nixlore.dev>
References: <353677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353677/commits/37226af6e86f5046ae4d11d959dfc0b51be9a32a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../great-expectations/default.nix            | 135 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 137 insertions(+)
 create mode 100644 pkgs/development/python-modules/great-expectations/default.nix

diff --git a/pkgs/development/python-modules/great-expectations/default.nix b/pkgs/development/python-modules/great-expectations/default.nix
new file mode 100644
index 000000000000..04a180c15eb3
--- /dev/null
+++ b/pkgs/development/python-modules/great-expectations/default.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  altair,
+  cryptography,
+  jinja2,
+  jsonschema,
+  marshmallow,
+  mistune,
+  numpy,
+  packaging,
+  pandas,
+  posthog,
+  pydantic,
+  pyparsing,
+  python-dateutil,
+  requests,
+  ruamel-yaml,
+  scipy,
+  tqdm,
+  tzlocal,
+
+  # test
+  pytestCheckHook,
+  pytest-mock,
+  pytest-order,
+  pytest-random-order,
+  click,
+  flaky,
+  freezegun,
+  invoke,
+  moto,
+  psycopg2,
+  requirements-parser,
+  responses,
+  sqlalchemy,
+}:
+
+buildPythonPackage rec {
+  pname = "great-expectations";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "great-expectations";
+    repo = "great_expectations";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TV07vmc0XdP6ICv7Kws79zACCsahZ6FlhplJHbpDFNk=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/conftest.py --replace 'locale.setlocale(locale.LC_ALL, "en_US.UTF-8")' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    altair
+    cryptography
+    jinja2
+    jsonschema
+    marshmallow
+    mistune
+    numpy
+    packaging
+    pandas
+    posthog
+    pydantic
+    pyparsing
+    python-dateutil
+    requests
+    ruamel-yaml
+    scipy
+    tqdm
+    tzlocal
+  ];
+
+  pythonRelaxDeps = [
+    "altair"
+    "pandas"
+    "posthog"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    pytest-order
+    pytest-random-order
+    click
+    flaky
+    freezegun
+    invoke
+    moto
+    psycopg2
+    requirements-parser
+    responses
+    sqlalchemy
+  ] ++ moto.optional-dependencies.s3 ++ moto.optional-dependencies.sns;
+
+  disabledTestPaths = [
+    # try to access external URLs:
+    "tests/integration/cloud/rest_contracts"
+    "tests/integration/spark"
+
+    # moto-related import errors:
+    "tests/actions"
+    "tests/data_context"
+    "tests/datasource"
+    "tests/execution_engine"
+
+    # locale-related rendering issues, mostly:
+    "tests/core/test__docs_decorators.py"
+    "tests/expectations/test_expectation_atomic_renderers.py"
+    "tests/render"
+  ];
+
+  disabledTests = [
+    # tries to access network:
+    "test_checkpoint_run_with_data_docs_and_slack_actions_emit_page_links"
+    "test_checkpoint_run_with_slack_action_no_page_links"
+  ];
+
+  pythonImportsCheck = [ "great_expectations" ];
+  pytestFlagsArray = [ "-m 'not spark and not postgresql and not snowflake'" ];
+
+  meta = {
+    description = "Library for writing unit tests for data validation";
+    homepage = "https://docs.greatexpectations.io";
+    changelog = "https://github.com/great-expectations/great_expectations/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8bcd85ca9ae3..800a5f16cf94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5451,6 +5451,8 @@ self: super: with self; {
 
   greatfet = callPackage ../development/python-modules/greatfet { };
 
+  great-expectations = callPackage ../development/python-modules/great-expectations { };
+
   great-tables = callPackage ../development/python-modules/great-tables { };
 
   greeclimate = callPackage ../development/python-modules/greeclimate { };
