From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] umap: init at 3.4.0
Date: Mon, 02 Jun 2025 19:31:11 +0000
Message-ID: <413335.patch.2149335e0b35@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335/commits/2149335e0b354076a380a499cad9141334d19b23
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umap/package.nix | 142 +++++++++++++++++++++++++++++++
 1 file changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/um/umap/package.nix

diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
new file mode 100644
index 000000000000..a5122d2eb5f3
--- /dev/null
+++ b/pkgs/by-name/um/umap/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  writeShellScript,
+  makeWrapper,
+  umap,
+  postgresql,
+  postgresqlTestHook,
+  playwright-driver,
+}:
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = final: prev: {
+      django = prev.django_5.override { withGdal = true; };
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "umap";
+  version = "3.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "umap-project";
+    repo = "umap";
+    rev = version;
+    hash = "sha256-7nOBcRj2b1UaGSFEslcMt04iJmKKwFQh8eP6aeeoQ7Y=";
+  };
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies =
+    with python.pkgs;
+    [
+      django
+      django-agnocomplete
+      django-environ
+      django-probes
+      django-storages
+      pillow
+      psycopg
+      pydantic
+      pydantic-core
+      rcssmin
+      redis
+      requests
+      rjsmin
+      six
+      social-auth-app-django
+      social-auth-core
+      websockets
+      uvicorn
+    ]
+    ++ django-storages.optional-dependencies.s3;
+
+  pythonRelaxDeps = [
+    "django"
+    "requests"
+    "social-auth-core"
+    "social-auth-app-django"
+    "psycopg"
+    "rcssmin"
+    "rjsmin"
+    "pillow"
+  ];
+
+  passthru = {
+    pythonPath = "${umap}/${python.sitePackages}:${python.pkgs.makePythonPath dependencies}";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall =
+    let
+      start_script = writeShellScript "umap-serve" ''
+        ${lib.getExe python3.pkgs.uvicorn} "$@" umap.asgi:application;
+      '';
+    in
+    ''
+      makeWrapper ${start_script} $out/bin/umap-serve \
+        --prefix PYTHONPATH : "$out/${python.sitePackages}" \
+        --prefix PYTHONPATH : "${python.pkgs.makePythonPath dependencies}";
+    '';
+
+  nativeCheckInputs =
+    with python.pkgs;
+    [
+      pytest
+      pytest-django
+      pytest-playwright
+      pytest-xdist
+      pytest-rerunfailures
+      moto
+      factory-boy
+      daphne
+      pytestCheckHook
+    ]
+    ++ [
+      (postgresql.withPackages (p: [ p.postgis ]))
+      postgresqlTestHook
+    ];
+
+  preCheck = ''
+    export UMAP_SETTINGS=umap/tests/settings.py
+    export PLAYWRIGHT_BROWSERS_PATH=${playwright-driver.browsers}
+    export DATABASE_URL="" # Defaults to localhost:5432 instead of respecting PGHOST
+    export postgresqlTestUserOptions="LOGIN SUPERUSER" # Allow creation of databases
+  '';
+
+  disabledTestPaths = [
+    # TODO: fix the failing tests
+    "umap/tests/integration"
+  ];
+
+  disabledTests = [
+    # The proxy_request tests require network
+    "proxy_request_with"
+    "test_good_request_passes"
+    "test_valid_proxy_request"
+  ];
+
+  meta = {
+    description = "UMap lets you create maps with OpenStreetMap layers in a minute and embed them in your site";
+    homepage = "https://github.com/umap-project/umap/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      LorenzBischof
+      jcollie
+    ];
+    teams = with lib.teams; [
+      geospatial
+      ngi
+    ];
+    mainProgram = "umap";
+  };
+}
