From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prefect: init at 3.2.7
Date: Sun, 23 Feb 2025 10:54:53 +0000
Message-ID: <384484.patch.18233063318d@nixpkgs.nixlore.dev>
In-Reply-To: <384484@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484/commits/18233063318dcc38c910da8ce22cef26ebd9c438
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prefect: use python3Packages
---
 pkgs/by-name/pr/prefect/package.nix | 173 ++++++++++++++++++++++++++++
 1 file changed, 173 insertions(+)
 create mode 100644 pkgs/by-name/pr/prefect/package.nix

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
new file mode 100644
index 000000000000..52c734533609
--- /dev/null
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -0,0 +1,173 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "prefect";
+  version = "3.2.7";
+  pyproject = true;
+
+  # Trying to install from source is challenging
+  # the packaging is using versioningit and looking for
+  # .git directory
+  # Source will be missing sdist, uv.lock, ui artefacts ...
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4kwGrKvDihBi6Gcvcf6ophNI6GGd+M4qR0nnu/AUK1Q=";
+  };
+
+  pythonRelaxDeps = [
+    "websockets"
+  ];
+
+  build-system = with python3Packages; [
+    hatchling
+    versioningit
+  ];
+
+  dependencies = with python3Packages; [
+    aiosqlite
+    alembic
+    anyio
+    apprise
+    asgi-lifespan
+    asyncpg
+    cachetools
+    click
+    cloudpickle
+    coolname
+    cryptography
+    dateparser
+    docker
+    exceptiongroup
+    fastapi
+    fsspec
+    graphviz
+    griffe
+    httpcore
+    httpx
+    humanize
+    importlib-metadata
+    jinja2
+    jinja2-humanize-extension
+    jsonpatch
+    jsonschema
+    opentelemetry-api
+    orjson
+    packaging
+    pathspec
+    pendulum
+    prometheus-client
+    pydantic
+    pydantic-core
+    pydantic-extra-types
+    pydantic-settings
+    python-dateutil
+    python-slugify
+    python-socks
+    pytz
+    pyyaml
+    readchar
+    rfc3339-validator
+    rich
+    ruamel-yaml
+    sniffio
+    sqlalchemy
+    toml
+    typer
+    typing-extensions
+    ujson
+    uvicorn
+    websockets
+  ];
+
+  optional-dependencies = with python3Packages; {
+    aws = [
+      # prefect-aws
+    ];
+    azure = [
+      # prefect-azure
+    ];
+    bitbucket = [
+      # prefect-bitbucket
+    ];
+    dask = [
+      # prefect-dask
+    ];
+    databricks = [
+      # prefect-databricks
+    ];
+    dbt = [
+      # prefect-dbt
+    ];
+    docker = [
+      # prefect-docker
+    ];
+    email = [
+      # prefect-email
+    ];
+    gcp = [
+      # prefect-gcp
+    ];
+    github = [
+      # prefect-github
+    ];
+    gitlab = [
+      # prefect-gitlab
+    ];
+    kubernetes = [
+      # prefect-kubernetes
+    ];
+    otel = [
+      opentelemetry-distro
+      opentelemetry-exporter-otlp
+      opentelemetry-instrumentation
+      opentelemetry-instrumentation-logging
+      opentelemetry-test-utils
+    ];
+    ray = [
+      # prefect-ray
+    ];
+    redis = [
+      # prefect-redis
+    ];
+    shell = [
+      # prefect-shell
+    ];
+    slack = [
+      # prefect-slack
+    ];
+    snowflake = [
+      # prefect-snowflake
+    ];
+    sqlalchemy = [
+      # prefect-sqlalchemy
+    ];
+  };
+
+  # Tests are not included in the pypi source
+  doCheck = false;
+  # nativeCheckInputs = (
+  #   with python3Packages;
+  #   [
+  #     pytestCheckHook
+  #     pytest-asyncio
+  #     pytest-cov
+  #     pytest-env
+  #     # pytest-flakefinder
+  #     pytest-mypy-plugins
+  #     pytest-timeout
+  #     pytest-xdist
+  #   ]
+  # );
+
+  meta = {
+    description = "Prefect is a workflow orchestration framework for building resilient data pipelines in Python";
+    homepage = "https://github.com/PrefectHQ/prefect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "prefect";
+  };
+}
