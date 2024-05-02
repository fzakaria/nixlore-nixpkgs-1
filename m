From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] glitchtip-backend: init at 4.0.9
Date: Thu, 02 May 2024 23:21:54 +0000
Message-ID: <308647.patch.4d43ba18980c@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/4d43ba18980cb78b14d88acab757d7c10a6308ba
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/frontend.nix |  57 ++++++++++++++
 pkgs/by-name/gl/glitchtip/package.nix  | 102 +++++++++++++++++++++++++
 2 files changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/gl/glitchtip/frontend.nix
 create mode 100644 pkgs/by-name/gl/glitchtip/package.nix

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
new file mode 100644
index 000000000000..fb3554faa9c6
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -0,0 +1,57 @@
+{ lib
+, fetchFromGitLab
+, buildNpmPackage
+, jq
+, moreutils
+}:
+
+buildNpmPackage rec {
+  pname = "glitchtip-frontend";
+  version = "4.0.9";
+
+  npmDepsHash = "sha256-mQAjvOmoDfvJiBCkiioWUhWqQE+SONUCm0wbxYyCCdo=";
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "glitchtip-frontend";
+    rev = "v${version}";
+    hash = "sha256-91ePKzaDM+YAGxCxT0XdIf3NJ9vFbLe9SYWdoMX+5Cg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  postPatch = ''
+    find . -name package.json | while IFS=$'\n' read -r pkg_json; do
+      <"$pkg_json" ${lib.getExe jq} '. + {
+        "devDependencies": .devDependencies | del(.cypress) | del(."cypress-localstorage-commands")
+      }' | ${moreutils}/bin/sponge "$pkg_json"
+    done
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build-prod
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist/glitchtip-frontend $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend for GlitchTip";
+    homepage = "https://glitchtip.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
new file mode 100644
index 000000000000..e05f88fe15de
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -0,0 +1,102 @@
+{ lib
+, python311
+, fetchFromGitLab
+, callPackage
+, stdenv
+, makeWrapper
+}:
+let
+  pythonPackages = with python311.pkgs; [
+    aiohttp
+    anonymizeip
+    boto3
+    celery
+    celery-batches
+    dj-rest-auth
+    dj-stripe
+    django
+    django-allauth
+    django-anymail
+    django-cors-headers
+    django-csp
+    django-environ
+    django-extensions
+    django-filter
+    django-import-export
+    django-ipware
+    django-ninja
+    django-organizations
+    django-prometheus
+    django-redis
+    django-rest-mfa
+    django-sql-utils
+    django-storages
+    djangorestframework
+    drf-nested-routers
+    google-cloud-logging
+    gunicorn
+    orjson
+    psycopg
+    sentry-sdk
+    symbolic
+    user-agents
+    uvicorn
+    uwsgi-chunked
+    whitenoise
+  ];
+
+  frontend = callPackage ./frontend.nix { };
+
+in
+stdenv.mkDerivation rec {
+  pname = "glitchtip";
+  version = "4.0.9";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "glitchtip-backend";
+    rev = "v${version}";
+    hash = "sha256-6WRJgRKU3cI1wPC5bPN+Vn8TtaNAcr1LlKweWH1aOmM=";
+  };
+
+  propagatedBuildInputs = pythonPackages;
+
+  nativeBuildInputs = [ makeWrapper python311 ];
+
+  passthru = {
+    inherit frontend;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    export DEBUG=0
+    export DEBUG_TOOLBAR=0
+
+    ln -s ${passthru.frontend} dist
+    python3 manage.py collectstatic
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r . $out/lib/glitchtip
+    chmod +x $out/lib/glitchtip/manage.py
+    makeWrapper $out/lib/glitchtip/manage.py $out/bin/glitchtip \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Django backend for GlitchTip";
+    homepage = "https://glitchtip.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "glitchtip";
+  };
+}
