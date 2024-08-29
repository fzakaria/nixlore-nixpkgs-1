From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] weblate: move extras from overrides into dependencies, add MIT license
Date: Thu, 29 Aug 2024 16:18:19 +0000
Message-ID: <338217.patch.2606ae99a748@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/2606ae99a7480514770370d96e4a85f469265ab2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some files are actually licensed by MIT
---
 pkgs/by-name/we/weblate/package.nix | 139 ++++++++++++++--------------
 1 file changed, 70 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index b27850ddbc68..93b73293955a 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -23,12 +23,6 @@ let
         # https://github.com/encode/django-rest-framework/discussions/9342
         disabledTests = (old.disabledTests or [ ]) ++ [ "test_invalid_inputs" ];
       });
-      celery = prev.celery.overridePythonAttrs (old: {
-        dependencies = old.dependencies ++ prev.celery.optional-dependencies.redis;
-      });
-      python-redis-lock = prev.python-redis-lock.overridePythonAttrs (old: {
-        dependencies = old.dependencies ++ prev.python-redis-lock.optional-dependencies.django;
-      });
     };
   };
 in
@@ -47,7 +41,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     rev = "refs/tags/weblate-${version}";
-    hash = "sha256-mVcVthOiUTTYGRIp6pcubMsHZW55P86ZCfeno6JjN4I=";
+    hash = "sha256-h5+0lOMD+H0ehtZ0bngA9bI5va1I5KjZH9boaEtXJPo=";
   };
 
   patches = [
@@ -76,67 +70,71 @@ python.pkgs.buildPythonApplication rec {
       ${python.pythonOnBuildForHost.interpreter} manage.py compress
     '';
 
-  dependencies = with python.pkgs; [
-    aeidon
-    ahocorasick-rs
-    borgbackup
-    celery
-    certifi
-    charset-normalizer
-    django-crispy-bootstrap3
-    cryptography
-    cssselect
-    cython
-    cyrtranslit
-    diff-match-patch
-    django-appconf
-    django-celery-beat
-    django-compressor
-    django-cors-headers
-    django-crispy-forms
-    django-filter
-    django-redis
-    django-otp
-    django-otp-webauthn
-    django
-    djangorestframework
-    filelock
-    fluent-syntax
-    gitpython
-    hiredis
-    html2text
-    iniparse
-    jsonschema
-    lxml
-    mistletoe
-    nh3
-    openpyxl
-    packaging
-    phply
-    pillow
-    pycairo
-    pygments
-    pygobject3
-    pyicumessageformat
-    pyparsing
-    python-dateutil
-    python-redis-lock
-    qrcode
-    rapidfuzz
-    redis
-    requests
-    ruamel-yaml
-    sentry-sdk
-    siphashc
-    social-auth-app-django
-    social-auth-core
-    tesserocr
-    translate-toolkit
-    translation-finder
-    user-agents
-    weblate-language-data
-    weblate-schemas
-  ];
+  dependencies =
+    with python.pkgs;
+    [
+      aeidon
+      ahocorasick-rs
+      (toPythonModule (borgbackup.override { python3 = python; }))
+      celery
+      certifi
+      charset-normalizer
+      django-crispy-bootstrap3
+      cryptography
+      cssselect
+      cython
+      cyrtranslit
+      diff-match-patch
+      django-appconf
+      django-celery-beat
+      django-compressor
+      django-cors-headers
+      django-crispy-forms
+      django-filter
+      django-redis
+      django-otp
+      django-otp-webauthn
+      django
+      djangorestframework
+      filelock
+      fluent-syntax
+      gitpython
+      hiredis
+      html2text
+      iniparse
+      jsonschema
+      lxml
+      mistletoe
+      nh3
+      openpyxl
+      packaging
+      phply
+      pillow
+      pycairo
+      pygments
+      pygobject3
+      pyicumessageformat
+      pyparsing
+      python-dateutil
+      python-redis-lock
+      qrcode
+      rapidfuzz
+      redis
+      requests
+      ruamel-yaml
+      sentry-sdk
+      siphashc
+      social-auth-app-django
+      social-auth-core
+      tesserocr
+      translate-toolkit
+      translation-finder
+      user-agents
+      weblate-language-data
+      weblate-schemas
+    ]
+    ++ python-redis-lock.optional-dependencies.django
+    ++ celery.optional-dependencies.redis;
 
   optional-dependencies = {
     postgres = with python.pkgs; [ psycopg ];
@@ -164,7 +162,10 @@ python.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
     homepage = "https://weblate.org/";
-    license = licenses.gpl3Plus;
+    license = with licenses; [
+      gpl3Plus
+      mit
+    ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ erictapen ];
   };
