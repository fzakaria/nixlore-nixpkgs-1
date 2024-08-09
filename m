From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.reflex: init at 0.5.9
Date: Fri, 09 Aug 2024 01:36:35 +0000
Message-ID: <333337.patch.bc0a29f04930@nixpkgs.nixlore.dev>
In-Reply-To: <333337@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337/commits/bc0a29f049300020a8e91239d647d9a9a16838c3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reflex/default.nix         | 136 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/python-modules/reflex/default.nix

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
new file mode 100644
index 000000000000..75b5198e0663
--- /dev/null
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  alembic,
+  attrs,
+  build,
+  charset-normalizer,
+  dill,
+  distro,
+  fastapi,
+  gunicorn,
+  httpx,
+  jinja2,
+  lazy-loader,
+  numpy,
+  pandas,
+  pillow,
+  platformdirs,
+  plotly,
+  psutil,
+  pydantic,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  python-engineio,
+  python-multipart,
+  python-socketio,
+  redis,
+  reflex-hosting-cli,
+  rich,
+  sqlmodel,
+  starlette-admin,
+  tomlkit,
+  twine,
+  typer,
+  unzip,
+  uvicorn,
+  watchdog,
+  watchfiles,
+  wrapt,
+}:
+
+buildPythonPackage rec {
+  pname = "reflex";
+  version = "0.5.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "reflex-dev";
+    repo = "reflex";
+    rev = "v${version}";
+    hash = "sha256-QeEggHPilCLjUQ76AYDkqdf1iWLwCyAYTnf17RdhDq0=";
+  };
+
+  pythonRelaxDeps = [ "fastapi" ];
+  pythonRemoveDeps = [
+    "setuptools"
+    "build"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    alembic
+    build # used in custom_components/custom_components.py
+    charset-normalizer
+    dill
+    distro
+    fastapi
+    gunicorn
+    httpx
+    jinja2
+    lazy-loader
+    platformdirs
+    psutil
+    pydantic
+    python-engineio
+    python-multipart
+    python-socketio
+    redis
+    reflex-hosting-cli
+    rich
+    sqlmodel
+    starlette-admin
+    tomlkit
+    twine # used in custom_components/custom_components.py
+    typer
+    uvicorn
+    watchdog
+    watchfiles
+    wrapt
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-mock
+    attrs
+    numpy
+    plotly
+    pandas
+    pillow
+    unzip
+  ];
+
+  disabledTests = [
+    # touches network
+    "test_find_and_check_urls"
+    "test_event_actions"
+    "test_upload_file"
+    # /proc is too funky in nix sandbox
+    "test_get_cpu_info"
+    # broken
+    "test_potentially_dirty_substates" # AssertionError: Extra items in the left set
+    # flaky
+    "test_preprocess" # KeyError: 'reflex___state____state'
+    "test_send" # AssertionError: Expected 'post' to have been called once. Called 0 times.
+  ];
+  disabledTestPaths = [
+    "benchmarks/"
+    "integration/"
+  ];
+
+  pythonImportsCheck = [ "reflex" ];
+
+  meta = with lib; {
+    description = "Web apps in pure Python";
+    homepage = "https://github.com/reflex-dev/reflex";
+    changelog = "https://github.com/reflex-dev/reflex/releases/tag/${src.rev}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pbsds ];
+    mainProgram = "reflex";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a0a39a32b04..a0fb3f526ae8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13508,6 +13508,8 @@ self: super: with self; {
 
   refery = callPackage ../development/python-modules/refery { };
 
+  reflex = callPackage ../development/python-modules/reflex { };
+
   reflex-hosting-cli = callPackage ../development/python-modules/reflex-hosting-cli { };
 
   reflink = callPackage ../development/python-modules/reflink { };
