From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] glitchtip: init at 4.2.5
Date: Sat, 01 Mar 2025 09:10:23 +0000
Message-ID: <386013.patch.f4381af03618@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/f4381af0361816f3831c943918c67c1bad59efcf
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: soyouzpanda <soyouzpanda@soyouzpanda.fr>
Co-authored-by: Nico Felbinger <nico@felbinger.eu>
---
 pkgs/by-name/gl/glitchtip/frontend.nix |  54 +++++++++++
 pkgs/by-name/gl/glitchtip/package.nix  | 128 +++++++++++++++++++++++++
 pkgs/by-name/gl/glitchtip/update.sh    |   5 +
 3 files changed, 187 insertions(+)
 create mode 100644 pkgs/by-name/gl/glitchtip/frontend.nix
 create mode 100644 pkgs/by-name/gl/glitchtip/package.nix
 create mode 100755 pkgs/by-name/gl/glitchtip/update.sh

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
new file mode 100644
index 000000000000..f1e3a6a6a0c5
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitLab,
+  buildNpmPackage,
+  jq,
+  moreutils,
+}:
+
+buildNpmPackage rec {
+  pname = "glitchtip-frontend";
+  version = "4.2.5";
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "glitchtip-frontend";
+    tag = "v${version}";
+    hash = "sha256-yLpDjHnt8ZwpT+KlmEtXMYgrpnbYlVzJ/MZMELVO/j8=";
+  };
+
+  npmDepsHash = "sha256-sR/p/JRVuaemN1euZ/VrJ0j1q7fkS/Zi6R1m6lPvygs=";
+
+  postPatch = ''
+    ${lib.getExe jq} '. + {
+      "devDependencies": .devDependencies | del(.cypress, ."cypress-localstorage-commands")
+    }' package.json | ${lib.getExe' moreutils "sponge"} package.json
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
+    cp -r dist/glitchtip-frontend/browser $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend for GlitchTip";
+    homepage = "https://glitchtip.com";
+    changelog = "https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+  };
+}
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
new file mode 100644
index 000000000000..946b75938c6f
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  python313,
+  fetchFromGitLab,
+  callPackage,
+  stdenv,
+  makeWrapper,
+}:
+
+let
+  python = python313.override {
+    packageOverrides = final: prev: {
+      django = final.django_5;
+      django-extensions = prev.django-extensions.overridePythonAttrs { doCheck = false; };
+    };
+  };
+
+  pythonPackages =
+    with python.pkgs;
+    [
+      aiohttp
+      anonymizeip
+      boto3
+      brotli
+      celery
+      celery-batches
+      dj-stripe
+      django
+      django-allauth
+      django-anymail
+      django-cors-headers
+      django-csp
+      django-environ
+      django-extensions
+      django-import-export
+      django-ipware
+      django-ninja
+      django-organizations
+      django-prometheus
+      django-redis
+      django-sql-utils
+      django-storages
+      google-cloud-logging
+      gunicorn
+      orjson
+      psycopg
+      pydantic
+      sentry-sdk
+      symbolic
+      user-agents
+      uvicorn
+      uwsgi-chunked
+      whitenoise
+    ]
+    ++ celery.optional-dependencies.redis
+    ++ django-allauth.optional-dependencies.mfa
+    ++ django-allauth.optional-dependencies.socialaccount
+    ++ django-redis.optional-dependencies.hiredis
+    ++ django-storages.optional-dependencies.boto3
+    ++ django-storages.optional-dependencies.azure
+    ++ django-storages.optional-dependencies.google
+    ++ psycopg.optional-dependencies.c
+    ++ psycopg.optional-dependencies.pool
+    ++ pydantic.optional-dependencies.email;
+
+  frontend = callPackage ./frontend.nix { };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glitchtip";
+  version = "4.2.5";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "glitchtip-backend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OTf2rvx+ONnB7pLB7rinztXL7l2eZfIuI7PosCXaOH8=";
+  };
+
+  propagatedBuildInputs = pythonPackages;
+
+  nativeBuildInputs = [
+    makeWrapper
+    python
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export DEBUG=0
+    export DEBUG_TOOLBAR=0
+
+    ln -s ${finalAttrs.passthru.frontend} dist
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
+    makeWrapper $out/lib/glitchtip/manage.py $out/bin/glitchtip-manage \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit frontend;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Open source Sentry API compatible error tracking platform";
+    homepage = "https://glitchtip.com";
+    changelog = "https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v${finalAttrs.version}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+    mainProgram = "glitchtip-manage";
+  };
+})
diff --git a/pkgs/by-name/gl/glitchtip/update.sh b/pkgs/by-name/gl/glitchtip/update.sh
new file mode 100755
index 000000000000..7076d162d211
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+nix-update glitchtip
+nix-update glitchtip.frontend
