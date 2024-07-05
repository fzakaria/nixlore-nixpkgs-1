From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] baserow package
Date: Fri, 05 Jul 2024 09:30:41 +0000
Message-ID: <324777.patch.5539ed6369e8@nixpkgs.nixlore.dev>
In-Reply-To: <324777@nixpkgs.nixlore.dev>
References: <324777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324777/commits/5539ed6369e889d92cb386a715db4551c697713c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baserow/package.nix |  93 +++++++++++-----
 pkgs/servers/baserow/default.nix    | 166 +++++++++++++++++++++++++---
 2 files changed, 216 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ba/baserow/package.nix b/pkgs/by-name/ba/baserow/package.nix
index c576bcd2b22a..ed16decbceb5 100644
--- a/pkgs/by-name/ba/baserow/package.nix
+++ b/pkgs/by-name/ba/baserow/package.nix
@@ -8,17 +8,17 @@
   antlr4_9,
   extraPremiumPatches ? [ ],
   postgresql,
-  postgresqlTestHook
+  postgresqlTestHook,
 }:
 
 let
 
-  version = "1.27.2";
+  version = "1.28.0";
   src = fetchFromGitHub {
     owner = "bram2w";
     repo = "baserow";
     rev = "refs/tags/${version}";
-    hash = "sha256-Dc7ehsn0OpnSWlEpoLXfUUE70Yd8KAZtHwB8fUO3Grc=";
+    hash = "sha256-wleBF1OwqaNt+xOZqz9S9E8wEhPJ4fLdWX2NLD4TcVA=";
   };
 
   python = python3.override {
@@ -27,6 +27,7 @@ let
       antlr4-python3-runtime = super.antlr4-python3-runtime.override {
         antlr4 = antlr4_9;
       };
+      django = super.django_5;
 
       baserow_premium = self.buildPythonPackage rec {
         inherit src version;
@@ -38,6 +39,12 @@ let
         patches = extraPremiumPatches;
 
         sourceRoot = "source/premium/backend";
+
+        postInstall = ''
+          cp src/baserow_premium/public_key_debug.pem $out/${python.sitePackages}/baserow_premium/
+          cp src/baserow_premium/public_key.pem $out/${python.sitePackages}/baserow_premium/
+          cp -r src/baserow_premium/prompts $out/${python.sitePackages}/baserow_premium/
+        '';
       };
 
       baserow_enterprise = self.buildPythonPackage rec {
@@ -65,6 +72,9 @@ python.pkgs.buildPythonApplication rec {
     sed -i 's|../../../../tests/cases/|../tests/cases/|' src/baserow/test_utils/helpers.py
 
     sed -i 's|addopts = --disable-warnings|addopts = --disable-warnings --ignore=../enterprise/backend/tests|' pytest.ini
+
+    # Support for Django 5.1
+    substituteInPlace src/baserow/contrib/database/fields/fields.py --replace-fail "is_hidden()" "hidden"
   '';
 
   nativeBuildInputs = [ makeWrapper ];
@@ -160,7 +170,7 @@ python.pkgs.buildPythonApplication rec {
   '';
   #
   nativeCheckInputs = with python.pkgs; [
-    #baserow_premium
+    baserow_premium
     boto3
     freezegun
     httpretty
@@ -177,18 +187,21 @@ python.pkgs.buildPythonApplication rec {
     postgresqlTestHook
   ];
 
-  env = {
-    PGDATABASE = "test_baserow";
-    PGUSER = "baserow";
-  };
+  pytestFlagsArray = [
+    "--exitfirst"
+  ];
 
   preCheck = ''
-    export DATABASE_HOST="localhost";
-    export postgresqlEnableTCP=1;
-    export postgresqlTestUserOptions="LOGIN SUPERUSER";
+    export PGUSER="baserow"
+    export DATABASE_HOST="localhost"
+    export postgresqlEnableTCP=1
+    export postgresqlTestUserOptions="LOGIN SUPERUSER"
   '';
 
-  checkInputs = with python.pkgs; [ fakeredis ];
+  checkInputs = with python.pkgs; [
+    fakeredis
+    pytest-mock
+  ];
 
   fixupPhase = ''
     cp -r src/baserow/contrib/database/{api,action,trash,formula,file_import} \
@@ -199,24 +212,48 @@ python.pkgs.buildPythonApplication rec {
   disabledTests = [
     # Disable linting checks
     "flake8_plugins"
-  ];
 
-  disabledTestPaths = [
-    # Disable enterprise & premium tests
-    # because they require a database.
-    "../enterprise/backend/tests"
-    "../enterprise/backend/src"
-    "../premium/backend/tests"
-    "../premium/backend/src"
-    # Disable database related tests
-    "tests/baserow/contrib/database"
-    "tests/baserow/api"
-    "tests/baserow/core"
-    "tests/baserow/ws"
-    # Requires an installed app or something, investigate later
-    "tests/baserow/contrib/builder/"
+    # Needs write permissions
+    "test_generate_ai_field_value_view_generative_ai_with_files"
+    "test_upload_files_from_file_field"
+    "test_audit_log_can_export_to_csv_all_entries"
+    "test_audit_log_can_export_to_csv_filtered_entries"
+    "test_workspace_audit_log_can_export_to_csv_filtered_entries"
+    "test_email_notifications_are_created_correctly"
+    "test_remove_unused_personal_views"
+    "test_files_are_served_by_base_file_storage_by_default"
+    "test_files_can_be_served_by_the_backend"
+    "test_secure_file_serve_requires_license_to_download_files"
+    "test_files_can_be_downloaded_by_the_backend_with_valid_license"
+    # AttributeError: 'called_once' is not a valid assertion. Use a spec for the mock if 'called_once' is meant to be an attribute
+    "test_notification_creation_on_creating_row_comment_mention"
+    "test_notify_only_new_mentions_when_updating_a_comment"
+    # Test requires internet connection
+    "test_create_and_get_oauth2_provider"
+    "test_update_oauth2_provider"
+    # AssertionError: assert '<?xml versio...</row></rows>' == '<?xml versio...</row></rows>'
+    "test_can_export_every_interesting_different_field_to_xml"
+    # AssertionError: assert {'count': 0, ...'results': []} == {'count': 1, ...a progetto'}]}
+    "test_audit_log_action_types_are_translated_in_the_admin_language"
+    "test_audit_log_entries_are_translated_in_the_user_language"
   ];
 
+  #disabledTestPaths = [
+  #  # Disable enterprise & premium tests
+  #  # because they require a database.
+  #  "../enterprise/backend/tests"
+  #  "../enterprise/backend/src"
+  #  "../premium/backend/tests"
+  #  "../premium/backend/src"
+  #  # Disable database related tests
+  #  "tests/baserow/contrib/database"
+  #  "tests/baserow/api"
+  #  "tests/baserow/core"
+  #  "tests/baserow/ws"
+  #  # Requires an installed app or something, investigate later
+  #  "tests/baserow/contrib/builder/"
+  #];
+
   pythonImportsCheck = [
     "baserow"
     "baserow_premium.config.settings"
@@ -226,7 +263,7 @@ python.pkgs.buildPythonApplication rec {
   DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
 
   passthru = {
-    ui = callPackage ./frontend.nix { };
+    frontend = callPackage ./frontend.nix { };
     #premium = baserow_premium;
     #enterprise = baserow_enterprise;
     # PYTHONPATH of all dependencies used by the package
diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index e0c5a6ef7773..dfe3bbe9865b 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -1,13 +1,13 @@
 { lib
-, fetchFromGitLab
+, fetchFromGitHub
 , makeWrapper
 , python3
+, callPackage
 , antlr4_9
 , nixosTests
 }:
 
 let
-
   python = python3.override {
     self = python;
     packageOverrides = self: super: {
@@ -17,41 +17,88 @@ let
 
       baserow_premium = self.buildPythonPackage rec {
         pname = "baserow_premium";
-        version = "1.12.1";
-        format = "setuptools";
+        version = "1.17.2";
+        foramt = "setuptools";
 
-        src = fetchFromGitLab {
-          owner = "bramw";
+        src = fetchFromGitHub {
+          owner = "bram2w";
           repo = pname;
           rev = "refs/tags/${version}";
-          hash = "sha256-zT2afl3QNE2dO3JXjsZXqSmm1lv3EorG3mYZLQQMQ2Q=";
+          hash = "sha256-eU//9iO8Eng+CcG6RlDediBHYI5EyHgGkN96Q7ZDnvI=";
         };
 
         sourceRoot = "${src.name}/premium/backend";
 
+        # https://gitlab.com/baserow/baserow/-/issues/1716
+        postPatch = ''
+          echo "fixing config package"
+          touch src/baserow_premium/config/__init__.py
+          touch src/baserow_premium/config/settings/__init__.py
+        '';
+
         doCheck = false;
       };
 
       django = super.django_3;
+
+      baserow_enterprise = self.buildPythonPackage rec {
+        pname = "baserow_enterprise";
+        version = "1.17.2";
+        foramt = "setuptools";
+
+        src = fetchFromGitHub {
+          owner = "bram2w";
+          repo = pname;
+          rev = "refs/tags/${version}";
+          hash = "sha256-eU//9iO8Eng+CcG6RlDediBHYI5EyHgGkN96Q7ZDnvI=";
+        };
+
+        sourceRoot = "source/enterprise/backend";
+
+        # https://gitlab.com/baserow/baserow/-/issues/1716
+        postPatch = ''
+          echo "fixing missing __init__.py"
+          touch src/baserow_enterprise/config/__init__.py
+          touch src/baserow_enterprise/config/settings/__init__.py
+          touch src/baserow_enterprise/api/teams/__init__.py
+          touch src/baserow_enterprise/api/sso/__init__.py
+          touch src/baserow_enterprise/api/sso/oauth2/__init__.py
+          touch src/baserow_enterprise/api/sso/saml/__init__.py
+          touch src/baserow_enterprise/api/admin/__init__.py
+          touch src/baserow_enterprise/api/admin/auth_provider/__init__.py
+          touch src/baserow_enterprise/auth_provider/__init__.py
+          touch src/baserow_enterprise/sso/__init__.py
+          touch src/baserow_enterprise/sso/oauth2/__init__.py
+          touch src/baserow_enterprise/sso/saml/__init__.py
+        '';
+
+
+        doCheck = false;
+      };
+
     };
   };
 in
 
 with python.pkgs; buildPythonApplication rec {
   pname = "baserow";
-  version = "1.12.1";
+  version = "1.17.2";
   format = "setuptools";
 
-  src = fetchFromGitLab {
-    owner = "bramw";
+  src = fetchFromGitHub {
+    owner = "bram2w";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-zT2afl3QNE2dO3JXjsZXqSmm1lv3EorG3mYZLQQMQ2Q=";
+    hash = "sha256-eU//9iO8Eng+CcG6RlDediBHYI5EyHgGkN96Q7ZDnvI=";
   };
 
   sourceRoot = "${src.name}/backend";
 
   postPatch = ''
+<<<<<<< HEAD
+=======
+<<<<<<< HEAD
+>>>>>>> d93a2b7f43ab (baserow package)
     # use input files to not depend on outdated peer dependencies
     mv requirements/base.{in,txt}
     mv requirements/dev.{in,txt}
@@ -61,6 +108,24 @@ with python.pkgs; buildPythonApplication rec {
       -e 's/[~<>=].*//' -i requirements/base.txt \
       -e 's/zope-interface/zope.interface/' \
       -e 's/\[standard\]//'
+<<<<<<< HEAD
+=======
+=======
+    echo "fixing missing __init__.py"
+    touch src/baserow/contrib/builder/domains/__init__.py
+    touch src/baserow/contrib/builder/pages/__init__.py
+    touch src/baserow/compat/api/trash/__init__.py
+    # remove dependency constraints
+    sed 's/[~<>=].*//' -i requirements/base.in requirements/base.txt
+    sed 's/zope-interface/zope.interface/' -i requirements/base.in requirements/base.txt
+    sed 's/\[standard\]//' -i requirements/base.in requirements/base.txt
+    # This variable do not support `redis+socket://`, let's separate all of them.
+    # https://gitlab.com/baserow/baserow/-/issues/1715
+    sed 's/CELERY_REDBEAT_REDIS_URL = REDIS_URL/CELERY_REDBEAT_REDIS_URL = os.getenv("REDIS_BEAT_URL", REDIS_URL)/' -i src/baserow/config/settings/base.py
+    sed 's/\"LOCATION\": REDIS_URL/\"LOCATION\": os.getenv("DJANGO_REDIS_URL", REDIS_URL)/' -i src/baserow/config/settings/base.py
+    sed 's/\"hosts\": \[REDIS_URL\]/\"hosts\": \[os.getenv("DJANGO_CHANNEL_REDIS_URL", REDIS_URL)\]/' -i src/baserow/config/settings/base.py
+>>>>>>> 636805f104e1 (baserow,baserow-frontend: 1.14.0 -> 1.17.2)
+>>>>>>> d93a2b7f43ab (baserow package)
   '';
 
   nativeBuildInputs = [
@@ -68,12 +133,33 @@ with python.pkgs; buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = [
+    google-api-core
+    google-cloud-core
+    google-cloud-storage
+    google-crc32c
+    google-resumable-media
+    azure-core
+    azure-storage-blob
+    isodate
+    baserow_premium
+    baserow_enterprise
+>>>>>>> 636805f104e1 (baserow,baserow-frontend: 1.14.0 -> 1.17.2)
     autobahn
+    brotli
+    decorator
+    validators
+    requests-oauthlib
+    pysaml2
+>>>>>>> d93a2b7f43ab (baserow package)
     advocate
     antlr4-python3-runtime
     boto3
     cached-property
     celery-redbeat
+<<<<<<< HEAD
+=======
+    celery-singleton
+>>>>>>> d93a2b7f43ab (baserow package)
     channels
     channels-redis
     daphne
@@ -84,7 +170,12 @@ with python.pkgs; buildPythonApplication rec {
     django-health-check
     django-redis
     django-storages
+<<<<<<< HEAD
     drf-jwt
+=======
+    django-cachalot
+    djangorestframework-simplejwt
+>>>>>>> d93a2b7f43ab (baserow package)
     drf-spectacular
     faker
     gunicorn
@@ -104,10 +195,38 @@ with python.pkgs; buildPythonApplication rec {
     unicodecsv
     uvicorn
     watchgod
+<<<<<<< HEAD
     zipp
   ] ++ uvicorn.optional-dependencies.standard;
 
   postInstall = ''
+=======
+    loguru
+    zipp
+    # OpenTelemetry dependencies…
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation-asgi
+    opentelemetry-instrumentation-aiohttp-client
+    opentelemetry-instrumentation-botocore
+    opentelemetry-instrumentation-celery
+    opentelemetry-instrumentation-dbapi
+    opentelemetry-instrumentation-django
+    opentelemetry-instrumentation-grpc
+    opentelemetry-instrumentation-logging
+    opentelemetry-instrumentation-psycopg2
+    opentelemetry-instrumentation-redis
+    opentelemetry-instrumentation-requests
+    opentelemetry-instrumentation-wsgi
+    opentelemetry-instrumentation
+    opentelemetry-sdk
+    opentelemetry-semantic-conventions
+    opentelemetry-util-http
+
+  ] ++ uvicorn.optional-dependencies.standard;
+
+  postInstall = ''
+    chmod +x $out/bin/baserow
     wrapProgram $out/bin/baserow \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       --prefix DJANGO_SETTINGS_MODULE : "baserow.config.settings.base"
@@ -122,6 +241,10 @@ with python.pkgs; buildPythonApplication rec {
     pyinstrument
     pytestCheckHook
     pytest-django
+<<<<<<< HEAD
+=======
+    pytest-asyncio
+>>>>>>> d93a2b7f43ab (baserow package)
     pytest-unordered
     responses
     zope-interface
@@ -142,18 +265,32 @@ with python.pkgs; buildPythonApplication rec {
     # Disable premium tests
     "../premium/backend/src/baserow_premium"
     "../premium/backend/tests/baserow_premium"
+    # Disable enterprise & premium tests
+    # because they require a database.
+    "../enterprise/backend/tests"
+    "../enterprise/backend/src"
+    "../premium/backend/tests"
+    "../premium/backend/src"
     # Disable database related tests
     "tests/baserow/contrib/database"
     "tests/baserow/api"
     "tests/baserow/core"
     "tests/baserow/ws"
+    # Requires an installed app or something, investigate later
+    "tests/baserow/contrib/builder/"
   ];
 
+  doCheck = false; # our disabled tests paths are not ignored for premium/backend because of an explicit testpaths I suppose.
+  # todo patch it.
+
+  pythonImportsCheck = [ "baserow" "baserow_premium.config.settings" "baserow_enterprise.config.settings" ];
+
   DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
 
-<<<<<<< HEAD
-=======
   passthru = {
+    ui = callPackage ./frontend.nix { };
+    premium = baserow_premium;
+    enterprise = baserow_enterprise;
     # PYTHONPATH of all dependencies used by the package
     inherit python;
     pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
@@ -163,12 +300,11 @@ with python.pkgs; buildPythonApplication rec {
     };
   };
 
->>>>>>> a7086efd42bc (nixos/tests/web-apps/baserow: init)
   meta = with lib; {
     description = "No-code database and Airtable alternative";
     homepage = "https://baserow.io";
     license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
     mainProgram = "baserow";
+    maintainers = with maintainers; [ raitobezarius julienmalka ];
   };
 }
