From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] baserow: 1.14.0 -> 1.28.0
Date: Fri, 05 Jul 2024 09:30:37 +0000
Message-ID: <324777.patch.e3fb1f50d5d7@nixpkgs.nixlore.dev>
In-Reply-To: <324777@nixpkgs.nixlore.dev>
References: <324777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324777/commits/e3fb1f50d5d76007820cfd957d6f2637ac291c0f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-backend-package-HTML-templates.patch |  26 ++
 pkgs/by-name/ba/baserow/package.nix           | 252 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 278 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ba/baserow/0001-backend-package-HTML-templates.patch
 create mode 100644 pkgs/by-name/ba/baserow/package.nix

diff --git a/pkgs/by-name/ba/baserow/0001-backend-package-HTML-templates.patch b/pkgs/by-name/ba/baserow/0001-backend-package-HTML-templates.patch
new file mode 100644
index 000000000000..ea090e5911f5
--- /dev/null
+++ b/pkgs/by-name/ba/baserow/0001-backend-package-HTML-templates.patch
@@ -0,0 +1,26 @@
+From d30489f46fec68ee2ddd369963fe22ed37999d81 Mon Sep 17 00:00:00 2001
+From: Raito Bezarius <masterancpp@gmail.com>
+Date: Mon, 8 May 2023 07:44:16 +0200
+Subject: [PATCH] backend: package HTML templates
+
+---
+ setup.py | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/setup.py b/setup.py
+index 0309d164..bee79602 100644
+--- a/setup.py
++++ b/setup.py
+@@ -30,6 +30,9 @@ setup(
+     "technical expertise. Build a table and define custom fields "
+     "like text, number, file and many more.",
+     platforms=["linux"],
++    package_data={
++        'baserow.core': ['templates/*.html', 'templates/*.eta', 'templates/**/*.eta', 'templates/**/*.html']
++    },
+     package_dir={"": "src"},
+     packages=find_packages("src"),
+     include_package_data=True,
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/ba/baserow/package.nix b/pkgs/by-name/ba/baserow/package.nix
new file mode 100644
index 000000000000..c576bcd2b22a
--- /dev/null
+++ b/pkgs/by-name/ba/baserow/package.nix
@@ -0,0 +1,252 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  python3,
+  callPackage,
+  nixosTests,
+  antlr4_9,
+  extraPremiumPatches ? [ ],
+  postgresql,
+  postgresqlTestHook
+}:
+
+let
+
+  version = "1.27.2";
+  src = fetchFromGitHub {
+    owner = "bram2w";
+    repo = "baserow";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Dc7ehsn0OpnSWlEpoLXfUUE70Yd8KAZtHwB8fUO3Grc=";
+  };
+
+  python = python3.override {
+    packageOverrides = self: super: {
+
+      antlr4-python3-runtime = super.antlr4-python3-runtime.override {
+        antlr4 = antlr4_9;
+      };
+
+      baserow_premium = self.buildPythonPackage rec {
+        inherit src version;
+        pname = "baserow_premium";
+        pyproject = true;
+
+        nativeBuildInputs = [ python.pkgs.setuptools ];
+
+        patches = extraPremiumPatches;
+
+        sourceRoot = "source/premium/backend";
+      };
+
+      baserow_enterprise = self.buildPythonPackage rec {
+        inherit src version;
+        pname = "baserow_enterprise";
+        pyproject = true;
+
+        nativeBuildInputs = [ python.pkgs.setuptools ];
+
+        sourceRoot = "source/enterprise/backend";
+      };
+
+    };
+  };
+in
+
+python.pkgs.buildPythonApplication rec {
+  inherit src version;
+  pname = "baserow";
+  format = "pyproject";
+
+  sourceRoot = "source/backend";
+
+  postPatch = ''
+    sed -i 's|../../../../tests/cases/|../tests/cases/|' src/baserow/test_utils/helpers.py
+
+    sed -i 's|addopts = --disable-warnings|addopts = --disable-warnings --ignore=../enterprise/backend/tests|' pytest.ini
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dependencies = with python.pkgs; [
+    advocate
+    antlr4-python3-runtime
+    autobahn
+    azure-core
+    azure-storage-blob
+    baserow_enterprise
+    baserow_premium
+    boto3
+    brotli
+    cached-property
+    celery-redbeat
+    celery-singleton
+    channels
+    channels-redis
+    daphne
+    decorator
+    dj-database-url
+    django-cachalot
+    django-celery-beat
+    django-celery-email
+    django-cors-headers
+    django-health-check
+    django-redis
+    django-storages
+    djangorestframework-simplejwt
+    drf-spectacular
+    faker
+    google-api-core
+    google-cloud-core
+    google-cloud-storage
+    google-crc32c
+    google-resumable-media
+    gunicorn
+    importlib-resources
+    isodate
+    itsdangerous
+    loguru
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation
+    opentelemetry-instrumentation-aiohttp-client
+    opentelemetry-instrumentation-asgi
+    opentelemetry-instrumentation-django
+    opentelemetry-instrumentation-grpc
+    opentelemetry-instrumentation-wsgi
+    opentelemetry-sdk
+    opentelemetry-semantic-conventions
+    opentelemetry-util-http
+    pillow
+    posthog
+    psutil
+    psycopg2
+    pyparsing
+    pysaml2
+    redis
+    regex
+    requests
+    requests-oauthlib
+    sentry-sdk
+    service-identity
+    setuptools
+    tqdm
+    twisted
+    unicodecsv
+    uvicorn
+    validators
+    watchgod
+    zipp
+
+    ollama
+    openai
+    langchain-core
+    prosemirror
+    opentelemetry-instrumentation-botocore
+    opentelemetry-instrumentation-celery
+    opentelemetry-instrumentation-psycopg2
+    opentelemetry-instrumentation-redis
+    opentelemetry-instrumentation-requests
+    icalendar
+  ] ++ uvicorn.optional-dependencies.standard;
+
+  postInstall = ''
+    wrapProgram $out/bin/baserow \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix DJANGO_SETTINGS_MODULE : "baserow.config.settings.base"
+
+    cp -r "${src}/tests" $out/${python.sitePackages}/baserow/
+  '';
+  #
+  nativeCheckInputs = with python.pkgs; [
+    #baserow_premium
+    boto3
+    freezegun
+    httpretty
+    openapi-spec-validator
+    pyinstrument
+    pytestCheckHook
+    pytest-django
+    pytest-asyncio
+    pytest-unordered
+    responses
+    zope_interface
+
+    postgresql
+    postgresqlTestHook
+  ];
+
+  env = {
+    PGDATABASE = "test_baserow";
+    PGUSER = "baserow";
+  };
+
+  preCheck = ''
+    export DATABASE_HOST="localhost";
+    export postgresqlEnableTCP=1;
+    export postgresqlTestUserOptions="LOGIN SUPERUSER";
+  '';
+
+  checkInputs = with python.pkgs; [ fakeredis ];
+
+  fixupPhase = ''
+    cp -r src/baserow/contrib/database/{api,action,trash,formula,file_import} \
+      $out/lib/${python.libPrefix}/site-packages/baserow/contrib/database/
+    cp -r src/baserow/core/management/backup $out/lib/${python.libPrefix}/site-packages/baserow/core/management/
+  '';
+
+  disabledTests = [
+    # Disable linting checks
+    "flake8_plugins"
+  ];
+
+  disabledTestPaths = [
+    # Disable enterprise & premium tests
+    # because they require a database.
+    "../enterprise/backend/tests"
+    "../enterprise/backend/src"
+    "../premium/backend/tests"
+    "../premium/backend/src"
+    # Disable database related tests
+    "tests/baserow/contrib/database"
+    "tests/baserow/api"
+    "tests/baserow/core"
+    "tests/baserow/ws"
+    # Requires an installed app or something, investigate later
+    "tests/baserow/contrib/builder/"
+  ];
+
+  pythonImportsCheck = [
+    "baserow"
+    "baserow_premium.config.settings"
+    "baserow_enterprise.config.settings"
+  ];
+
+  DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
+
+  passthru = {
+    ui = callPackage ./frontend.nix { };
+    #premium = baserow_premium;
+    #enterprise = baserow_enterprise;
+    # PYTHONPATH of all dependencies used by the package
+    inherit python;
+    pythonPath = python.pkgs.makePythonPath dependencies;
+
+    tests = {
+      inherit (nixosTests) baserow;
+    };
+  };
+
+  meta = {
+    description = "No-code database and Airtable alternative";
+    homepage = "https://baserow.io";
+    changelog = "https://github.com/bram2w/baserow/blob/${src.rev}/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      julienmalka
+      onny
+      raitobezarius
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9c67d18a97c..16480f175044 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24121,8 +24121,6 @@ with pkgs;
 
   asterisk-ldap = lowPrio (asterisk.override { ldapSupport = true; });
 
-  baserow = callPackage ../servers/baserow { };
-
   bftpd = callPackage ../servers/ftp/bftpd { };
 
   bind = callPackage ../servers/dns/bind { };
