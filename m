From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] baserow: drop
Date: Sat, 25 Jan 2025 19:06:51 +0000
Message-ID: <376781.patch.6537eec375d7@nixpkgs.nixlore.dev>
In-Reply-To: <376781@nixpkgs.nixlore.dev>
References: <376781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376781/commits/6537eec375d7d90c800443bf320c64cf281a0cd4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses django 3, which went EOL in 2024/04 and is now finally
being removed. The maintainer has been notified in #262907 but remained
unresponsive.
---
 pkgs/by-name/ba/baserow/package.nix | 163 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 163 deletions(-)
 delete mode 100644 pkgs/by-name/ba/baserow/package.nix

diff --git a/pkgs/by-name/ba/baserow/package.nix b/pkgs/by-name/ba/baserow/package.nix
deleted file mode 100644
index 27b9a1961fd2..000000000000
--- a/pkgs/by-name/ba/baserow/package.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  makeWrapper,
-  python3,
-  antlr4_9,
-}:
-
-let
-
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      antlr4-python3-runtime = super.antlr4-python3-runtime.override {
-        antlr4 = antlr4_9;
-      };
-
-      baserow_premium = self.buildPythonPackage rec {
-        pname = "baserow_premium";
-        version = "1.12.1";
-        format = "setuptools";
-
-        src = fetchFromGitLab {
-          owner = "bramw";
-          repo = "baserow_premium";
-          rev = "refs/tags/${version}";
-          hash = "sha256-zT2afl3QNE2dO3JXjsZXqSmm1lv3EorG3mYZLQQMQ2Q=";
-        };
-
-        sourceRoot = "${src.name}/premium/backend";
-
-        doCheck = false;
-      };
-
-      django = super.django_3;
-    };
-  };
-in
-
-with python.pkgs;
-buildPythonApplication rec {
-  pname = "baserow";
-  version = "1.12.1";
-  format = "setuptools";
-
-  src = fetchFromGitLab {
-    owner = "bramw";
-    repo = "baserow";
-    rev = "refs/tags/${version}";
-    hash = "sha256-zT2afl3QNE2dO3JXjsZXqSmm1lv3EorG3mYZLQQMQ2Q=";
-  };
-
-  sourceRoot = "${src.name}/backend";
-
-  postPatch = ''
-    # use input files to not depend on outdated peer dependencies
-    mv requirements/base.{in,txt}
-    mv requirements/dev.{in,txt}
-
-    # remove dependency constraints
-    sed -i requirements/base.txt \
-      -e 's/[~<>=].*//' -i requirements/base.txt \
-      -e 's/zope-interface/zope.interface/' \
-      -e 's/\[standard\]//'
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  propagatedBuildInputs = [
-    autobahn
-    advocate
-    antlr4-python3-runtime
-    boto3
-    cached-property
-    celery-redbeat
-    channels
-    channels-redis
-    daphne
-    dj-database-url
-    django-celery-beat
-    django-celery-email
-    django-cors-headers
-    django-health-check
-    django-redis
-    django-storages
-    drf-jwt
-    drf-spectacular
-    faker
-    gunicorn
-    importlib-resources
-    itsdangerous
-    pillow
-    pyparsing
-    psutil
-    psycopg2
-    redis
-    regex
-    requests
-    service-identity
-    setuptools
-    tqdm
-    twisted
-    unicodecsv
-    uvicorn
-    watchgod
-    zipp
-  ]
-  ++ uvicorn.optional-dependencies.standard;
-
-  postInstall = ''
-    wrapProgram $out/bin/baserow \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix DJANGO_SETTINGS_MODULE : "baserow.config.settings.base"
-  '';
-
-  nativeCheckInputs = [
-    baserow_premium
-    boto3
-    freezegun
-    httpretty
-    openapi-spec-validator
-    pyinstrument
-    pytestCheckHook
-    pytest-django
-    pytest-unordered
-    responses
-    zope-interface
-  ];
-
-  fixupPhase = ''
-    cp -r src/baserow/contrib/database/{api,action,trash,formula,file_import} \
-      $out/${python.sitePackages}/baserow/contrib/database/
-    cp -r src/baserow/core/management/backup $out/${python.sitePackages}/baserow/core/management/
-  '';
-
-  disabledTests = [
-    # Disable linting checks
-    "flake8_plugins"
-  ];
-
-  disabledTestPaths = [
-    # Disable premium tests
-    "../premium/backend/src/baserow_premium"
-    "../premium/backend/tests/baserow_premium"
-    # Disable database related tests
-    "tests/baserow/contrib/database"
-    "tests/baserow/api"
-    "tests/baserow/core"
-    "tests/baserow/ws"
-  ];
-
-  DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
-
-  meta = with lib; {
-    description = "No-code database and Airtable alternative";
-    homepage = "https://baserow.io";
-    license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
-    mainProgram = "baserow";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ecf82a7e70b4..296cbcc85985 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -338,6 +338,7 @@ mapAliases {
   badwolf = throw "'badwolf' has been removed due to being unmaintained"; # Added 2025-04-15
   baget = throw "'baget' has been removed due to being unmaintained";
   base16-builder = throw "'base16-builder' has been removed due to being unmaintained"; # Added 2025-06-03
+  baserow = throw "baserow has been removed, due to lack of maintenance"; # Added 2025-08-02
   bashInteractive_5 = throw "'bashInteractive_5' has been renamed to/replaced by 'bashInteractive'"; # Converted to throw 2024-10-17
   bash_5 = throw "'bash_5' has been renamed to/replaced by 'bash'"; # Converted to throw 2024-10-17
   bareboxTools = throw "bareboxTools has been removed due to lack of interest in maintaining it in nixpkgs"; # Added 2025-04-19
