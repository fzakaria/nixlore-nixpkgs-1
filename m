From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lasuite-meet: init at 0.1.24
Date: Mon, 23 Jun 2025 11:19:11 +0000
Message-ID: <419228.patch.1d58e47e604e@nixpkgs.nixlore.dev>
In-Reply-To: <419228@nixpkgs.nixlore.dev>
References: <419228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419228/commits/1d58e47e604ec13b32ef88046ae9956631788ca4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lasuite-meet/environment_variables.patch  | 118 ++++++++++++++++++
 pkgs/by-name/la/lasuite-meet/package.nix      | 111 ++++++++++++++++
 .../la/lasuite-meet/secure_settings.patch     |  52 ++++++++
 3 files changed, 281 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-meet/environment_variables.patch
 create mode 100644 pkgs/by-name/la/lasuite-meet/package.nix
 create mode 100644 pkgs/by-name/la/lasuite-meet/secure_settings.patch

diff --git a/pkgs/by-name/la/lasuite-meet/environment_variables.patch b/pkgs/by-name/la/lasuite-meet/environment_variables.patch
new file mode 100644
index 000000000000..cb93cf674f58
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-meet/environment_variables.patch
@@ -0,0 +1,118 @@
+From eda0ba42dc89f065565f25eefffefa7e5050d946 Mon Sep 17 00:00:00 2001
+From: soyouzpanda <soyouzpanda@soyouzpanda.fr>
+Date: Fri, 16 May 2025 23:46:36 +0200
+Subject: [PATCH] =?UTF-8?q?=F0=9F=94=A7(backend)=20support=20`=5FFILE`=20f?=
+ =?UTF-8?q?or=20secret=20environment=20variables?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Allow configuration variables that handles secrets, like
+`DJANGO_SECRET_KEY` to be able to read from a file which is given
+through an environment file.
+
+For example, if `DJANGO_SECRET_KEY_FILE` is set to
+`/var/lib/meet/django-secret-key`, the value of `DJANGO_SECRET_KEY` will
+be the content of `/var/lib/meet/django-secret-key`.
+---
+ meet/settings.py | 19 ++++++++++---------
+ pyproject.toml   |  2 +-
+ 2 files changed, 11 insertions(+), 10 deletions(-)
+
+diff --git a/meet/settings.py b/meet/settings.py
+index 1b4ed9c..58de93a 100755
+--- a/meet/settings.py
++++ b/meet/settings.py
+@@ -18,6 +18,7 @@ from django.utils.translation import gettext_lazy as _
+ 
+ import sentry_sdk
+ from configurations import Configuration, values
++from lasuite.configuration.values import SecretFileValue
+ from sentry_sdk.integrations.django import DjangoIntegration
+ from sentry_sdk.integrations.logging import ignore_logger
+ 
+@@ -73,7 +74,7 @@ class Base(Configuration):
+ 
+     # Security
+     ALLOWED_HOSTS = values.ListValue([])
+-    SECRET_KEY = values.Value(None)
++    SECRET_KEY = SecretFileValue(None)
+     SILENCED_SYSTEM_CHECKS = values.ListValue([])
+     ALLOW_UNSECURE_USER_LISTING = values.BooleanValue(
+         False, environ_name="ALLOW_UNSECURE_USER_LISTING", environ_prefix=None
+@@ -93,7 +94,7 @@ class Base(Configuration):
+             ),
+             "NAME": values.Value("meet", environ_name="DB_NAME", environ_prefix=None),
+             "USER": values.Value("dinum", environ_name="DB_USER", environ_prefix=None),
+-            "PASSWORD": values.Value(
++            "PASSWORD": SecretFileValue(
+                 "pass", environ_name="DB_PASSWORD", environ_prefix=None
+             ),
+             "HOST": values.Value(
+@@ -128,10 +129,10 @@ class Base(Configuration):
+     AWS_S3_ENDPOINT_URL = values.Value(
+         environ_name="AWS_S3_ENDPOINT_URL", environ_prefix=None
+     )
+-    AWS_S3_ACCESS_KEY_ID = values.Value(
++    AWS_S3_ACCESS_KEY_ID = SecretFileValue(
+         environ_name="AWS_S3_ACCESS_KEY_ID", environ_prefix=None
+     )
+-    AWS_S3_SECRET_ACCESS_KEY = values.Value(
++    AWS_S3_SECRET_ACCESS_KEY = SecretFileValue(
+         environ_name="AWS_S3_SECRET_ACCESS_KEY", environ_prefix=None
+     )
+     AWS_S3_REGION_NAME = values.Value(
+@@ -325,7 +326,7 @@ class Base(Configuration):
+     EMAIL_BACKEND = values.Value("django.core.mail.backends.smtp.EmailBackend")
+     EMAIL_HOST = values.Value(None)
+     EMAIL_HOST_USER = values.Value(None)
+-    EMAIL_HOST_PASSWORD = values.Value(None)
++    EMAIL_HOST_PASSWORD = SecretFileValue(None)
+     EMAIL_PORT = values.PositiveIntegerValue(None)
+     EMAIL_USE_TLS = values.BooleanValue(False)
+     EMAIL_USE_SSL = values.BooleanValue(False)
+@@ -383,7 +384,7 @@ class Base(Configuration):
+     OIDC_RP_CLIENT_ID = values.Value(
+         "meet", environ_name="OIDC_RP_CLIENT_ID", environ_prefix=None
+     )
+-    OIDC_RP_CLIENT_SECRET = values.Value(
++    OIDC_RP_CLIENT_SECRET = SecretFileValue(
+         None,
+         environ_name="OIDC_RP_CLIENT_SECRET",
+         environ_prefix=None,
+@@ -457,8 +458,8 @@ class Base(Configuration):
+ 
+     # Video conference configuration
+     LIVEKIT_CONFIGURATION = {
+-        "api_key": values.Value(environ_name="LIVEKIT_API_KEY", environ_prefix=None),
+-        "api_secret": values.Value(
++        "api_key": SecretFileValue(environ_name="LIVEKIT_API_KEY", environ_prefix=None),
++        "api_secret": SecretFileValue(
+             environ_name="LIVEKIT_API_SECRET", environ_prefix=None
+         ),
+         "url": values.Value(environ_name="LIVEKIT_API_URL", environ_prefix=None),
+@@ -528,7 +529,7 @@ class Base(Configuration):
+         environ_name="MARKETING_SERVICE_CLASS",
+         environ_prefix=None,
+     )
+-    BREVO_API_KEY = values.Value(
++    BREVO_API_KEY = SecretFileValue(
+         None, environ_name="BREVO_API_KEY", environ_prefix=None
+     )
+     BREVO_API_CONTACT_LIST_IDS = values.ListValue(
+diff --git a/pyproject.toml b/pyproject.toml
+index 70f1a8c..4ac5ab3 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -32,7 +32,7 @@ dependencies = [
+     "django-configurations==2.5.1",
+     "django-cors-headers==4.7.0",
+     "django-countries==7.6.1",
+-    "django-lasuite==0.0.7",
++    "django-lasuite[all]==0.0.9",
+     "django-parler==2.3",
+     "redis==5.2.1",
+     "django-redis==5.4.0",
+-- 
+2.47.2
+
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
new file mode 100644
index 000000000000..0540a34d57f2
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = (self: super: { django = super.django_5_2; });
+  };
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "lasuite-meet";
+  version = "0.1.24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "meet";
+    tag = "v${version}";
+    hash = "sha256-A+dfSDbLVcDayAAoI1fwtfanFB8pLc9mA+qzz7SEvTA=";
+  };
+
+  sourceRoot = "source/src/backend";
+
+  patches = [
+    # Support for $ENVIRONMENT_vARIABLE_FILE to be able to pass secret files
+    # See: https://github.com/suitenumerique/meet/pull/566
+    ./environment_variables.patch
+    # Support configuration throught environment variables for SECURE_*
+    ./secure_settings.patch
+  ];
+
+  build-system = with python.pkgs; [ setuptools ];
+
+  dependencies = with python.pkgs; [
+    aiohttp
+    boto3
+    brevo-python
+    brotli
+    celery
+    django
+    django-configurations
+    django-cors-headers
+    django-countries
+    django-extensions
+    django-lasuite
+    django-parler
+    django-redis
+    django-storages
+    django-timezone-field
+    djangorestframework
+    dockerflow
+    drf-spectacular
+    drf-spectacular-sidecar
+    easy-thumbnails
+    factory-boy
+    gunicorn
+    jsonschema
+    june-analytics-python
+    livekit-api
+    markdown
+    mozilla-django-oidc
+    nested-multipart-parser
+    psycopg
+    pyjwt
+    pyopenssl
+    python-frontmatter
+    redis
+    requests
+    sentry-sdk
+    whitenoise
+  ];
+
+  pythonRelaxDeps = true;
+
+  postBuild = ''
+    export DJANGO_DATA_DIR=$(pwd)/data
+    ${python.pythonOnBuildForHost.interpreter} manage.py collectstatic --noinput --clear
+  '';
+
+  postInstall =
+    let
+      pythonPath = python.pkgs.makePythonPath dependencies;
+    in
+    ''
+      mkdir -p $out/{bin,share}
+
+      cp ./manage.py $out/bin/.manage.py
+      cp -r data/static $out/share
+      chmod +x $out/bin/.manage.py
+
+      makeWrapper $out/bin/.manage.py $out/bin/meet \
+        --prefix PYTHONPATH : "${pythonPath}"
+      makeWrapper ${lib.getExe python.pkgs.celery} $out/bin/celery \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
+      makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/gunicorn \
+        --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
+    '';
+
+  meta = {
+    description = "Open source alternative to Google Meet and Zoom powered by LiveKit: HD video calls, screen sharing, and chat features. Built with Django and React";
+    homepage = "https://github.com/suitenumerique/meet";
+    changelog = "https://github.com/suitenumerique/meet/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "meet";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/la/lasuite-meet/secure_settings.patch b/pkgs/by-name/la/lasuite-meet/secure_settings.patch
new file mode 100644
index 000000000000..f1f9caac3385
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-meet/secure_settings.patch
@@ -0,0 +1,52 @@
+From d7bbf24df5eecb61caebdf55b0d26da60a9d9609 Mon Sep 17 00:00:00 2001
+From: soyouzpanda <soyouzpanda@soyouzpanda.fr>
+Date: Fri, 16 May 2025 23:41:12 +0200
+Subject: [PATCH 1/2] =?UTF-8?q?=F0=9F=94=A7(backend)=20allow=20SECURE=20en?=
+ =?UTF-8?q?vironment=20variables=20to=20be=20configured?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+---
+ meet/settings.py | 19 ++++++++++++-------
+ 1 file changed, 12 insertions(+), 7 deletions(-)
+
+diff --git a/meet/settings.py b/meet/settings.py
+index ebb0837..9c67986 100755
+--- a/meet/settings.py
++++ b/meet/settings.py
+@@ -755,19 +755,24 @@ class Production(Base):
+     # - Your proxy sets the X-Forwarded-Proto header and sends it to Django
+     #
+     # In other cases, you should comment the following line to avoid security issues.
+-    SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTO", "https")
+-    SECURE_HSTS_SECONDS = 60
+-    SECURE_HSTS_PRELOAD = True
+-    SECURE_HSTS_INCLUDE_SUBDOMAINS = True
+-    SECURE_SSL_REDIRECT = True
++    SECURE_PROXY_SSL_HEADER = values.TupleValue(("HTTP_X_FORWARDED_PROTO", "https"),
++                                                environ_name="SECURE_PROXY_SSL_HEADER")
++    SECURE_HSTS_SECONDS = values.IntegerValue(
++        60, environ_name="SECURE_HSTS_SECONDS")
++    SECURE_HSTS_PRELOAD = values.BooleanValue(
++        True, environ_name="SECURE_HSTS_PRELOAD")
++    SECURE_HSTS_INCLUDE_SUBDOMAINS = values.BooleanValue(
++        True, environ_name="SECURE_HSTS_INCLUDE_SUBDOMAINS")
++    SECURE_SSL_REDIRECT = values.BooleanValue(
++        True, environ_name="SECURE_SSL_REDIRECT")
+     SECURE_REDIRECT_EXEMPT = [
+         "^__lbheartbeat__",
+         "^__heartbeat__",
+     ]
+ 
+     # Modern browsers require to have the `secure` attribute on cookies with `Samesite=none`
+-    CSRF_COOKIE_SECURE = True
+-    SESSION_COOKIE_SECURE = True
++    CSRF_COOKIE_SECURE = values.BooleanValue(True, environ_name="CSRF_COOKIE_SECURE")
++    SESSION_COOKIE_SECURE = values.BooleanValue(True, environ_name="SESSION_COOKIE_SECURE")
+ 
+     # Privacy
+     SECURE_REFERRER_POLICY = "same-origin"
+-- 
+2.47.2
+
