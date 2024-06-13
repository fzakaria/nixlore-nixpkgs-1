From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 15:28:12 +0000
Message-ID: <319593.patch.25e4a3d7db32@nixpkgs.nixlore.dev>
In-Reply-To: <319593@nixpkgs.nixlore.dev>
References: <319593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319593/commits/25e4a3d7db32499012bc9fb8ab0fa1fe41c1c994
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 389c3e21e2a31993561dd9976df060eede329134)
---
 pkgs/by-name/ir/irrd/package.nix   | 178 +++++++++++++++++++++++++++++
 pkgs/servers/misc/irrd/default.nix | 163 --------------------------
 pkgs/top-level/all-packages.nix    |   2 -
 3 files changed, 178 insertions(+), 165 deletions(-)
 create mode 100644 pkgs/by-name/ir/irrd/package.nix
 delete mode 100644 pkgs/servers/misc/irrd/default.nix

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
new file mode 100644
index 000000000000..eb5fb60682ec
--- /dev/null
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -0,0 +1,178 @@
+{ lib
+, python3
+, fetchPypi
+, fetchFromGitHub
+, fetchpatch
+, git
+, postgresql
+, postgresqlTestHook
+, redis
+}:
+
+let
+  py = python3.override {
+    packageOverrides = final: prev: {
+      # sqlalchemy 1.4.x or 2.x are not supported
+      sqlalchemy = prev.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
+        version = "1.3.24";
+        src = fetchPypi {
+          pname = "SQLAlchemy";
+          inherit version;
+          hash = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
+        };
+        doCheck = false;
+      });
+      alembic = prev.alembic.overridePythonAttrs (lib.const {
+        doCheck = false;
+      });
+      factory-boy = prev.factory-boy.overridePythonAttrs (lib.const {
+        doCheck = false;
+      });
+      beautifultable = prev.beautifultable.overridePythonAttrs (oldAttrs: rec {
+        version = "0.8.0";
+        src = fetchPypi {
+          inherit (oldAttrs) pname;
+          inherit version;
+          hash = "sha256-1E2VUbvte/qIZ1Mk+E77mqhXOE1E6fsh61MPCgutuBU=";
+        };
+        doCheck = false;
+      });
+    };
+  };
+in
+
+py.pkgs.buildPythonPackage rec {
+  pname = "irrd";
+  version = "4.4.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "irrdnet";
+    repo = "irrd";
+    rev = "v${version}";
+    hash = "sha256-UIOKXU92JEOeVdpYLNmDBtLn0u3LMdKItcn9bFd9u8g=";
+  };
+
+  patches = [
+    # starlette 0.37.2 reverted the behaviour change which this adjusted to
+    (fetchpatch {
+      url = "https://github.com/irrdnet/irrd/commit/43e26647e18f8ff3459bbf89ffbff329a0f1eed5.patch";
+      revert = true;
+      hash = "sha256-G216rHfWMZIl9GuXBz6mjHCIm3zrfDDLSmHQK/HkkzQ=";
+    })
+    # Backport build fix for webauthn 2.1
+    (fetchpatch {
+      url = "https://github.com/irrdnet/irrd/commit/20b771e1ee564f38e739fdb0a2a79c10319f638f.patch";
+      hash = "sha256-PtNdhSoFPT1kt71kFsySp/VnUpUdO23Gu9FKknHLph8=";
+      includes = ["irrd/webui/auth/endpoints_mfa.py"];
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail psycopg2-binary psycopg2
+  '';
+  pythonRelaxDeps = true;
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  nativeCheckInputs = [
+    git
+    redis
+    postgresql
+    postgresqlTestHook
+  ] ++ (with py.pkgs; [
+    pytest-asyncio
+    pytest-freezegun
+    pytestCheckHook
+    smtpdfix
+    httpx
+  ]);
+
+  propagatedBuildInputs = with py.pkgs; [
+    python-gnupg
+    passlib
+    bcrypt
+    ipy
+    ordered-set
+    beautifultable
+    pyyaml
+    datrie
+    setproctitle
+    python-daemon
+    pid
+    py.pkgs.redis
+    hiredis
+    coredis
+    requests
+    pytz
+    ariadne
+    uvicorn
+    starlette
+    psutil
+    asgiref
+    pydantic
+    typing-extensions
+    py-radix-sr
+    psycopg2
+    sqlalchemy
+    alembic
+    ujson
+    wheel
+    websockets
+    limits
+    factory-boy
+    webauthn
+    wtforms
+    imia
+    starlette-wtf
+    zxcvbn
+    pyotp
+    asgi-logger
+    wtforms-bootstrap5
+    email-validator
+    jinja2
+  ] ++ py.pkgs.uvicorn.optional-dependencies.standard;
+
+  preCheck = ''
+    redis-server &
+    REDIS_PID=$!
+
+    while ! redis-cli --scan ; do
+      echo waiting for redis
+      sleep 1
+    done
+
+    export SMTPD_HOST=127.0.0.1
+    export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
+    export IRRD_REDIS_URL="redis://localhost/1"
+  '';
+
+  # required for test_object_writing_and_status_checking
+  postgresqlTestSetupPost = ''
+    echo "track_commit_timestamp=on" >> $PGDATA/postgresql.conf
+    pg_ctl restart
+  '';
+
+  postCheck = ''
+    kill $REDIS_PID
+  '';
+
+  # skip tests that require internet access
+  disabledTests = [
+    "test_020_dash_o_noop"
+    "test_050_non_json_response"
+  ];
+
+  meta = with lib; {
+    changelog = "https://irrd.readthedocs.io/en/v${version}/releases/";
+    description = "An Internet Routing Registry database server, processing IRR objects in the RPSL format";
+    license = licenses.mit;
+    homepage = "https://github.com/irrdnet/irrd";
+    maintainers = teams.wdz.members;
+  };
+}
+
diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
deleted file mode 100644
index c2ce5bed86e0..000000000000
--- a/pkgs/servers/misc/irrd/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-, fetchFromGitHub
-, fetchpatch
-, git
-, postgresql
-, postgresqlTestHook
-, redis
-}:
-
-let
-  py = python3.override {
-    packageOverrides = final: prev: {
-      # sqlalchemy 1.4.x or 2.x are not supported
-      sqlalchemy = prev.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.24";
-        src = fetchPypi {
-          pname = "SQLAlchemy";
-          inherit version;
-          hash = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
-        };
-        doCheck = false;
-      });
-      alembic = prev.alembic.overridePythonAttrs (lib.const {
-        doCheck = false;
-      });
-      factory-boy = prev.factory-boy.overridePythonAttrs (lib.const {
-        doCheck = false;
-      });
-      beautifultable = prev.beautifultable.overridePythonAttrs (oldAttrs: rec {
-        version = "0.8.0";
-        src = fetchPypi {
-          inherit (oldAttrs) pname;
-          inherit version;
-          hash = "sha256-1E2VUbvte/qIZ1Mk+E77mqhXOE1E6fsh61MPCgutuBU=";
-        };
-        doCheck = false;
-      });
-    };
-  };
-in
-
-py.pkgs.buildPythonPackage rec {
-  pname = "irrd";
-  version = "4.4.2";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "irrdnet";
-    repo = "irrd";
-    rev = "v${version}";
-    hash = "sha256-vZSuBP44ZvN0mu2frcaQNZN/ilvKWIY9ETnrStzSnG0=";
-  };
-  patches = [
-    # replace poetry dependency with poetry-core
-    # https://github.com/irrdnet/irrd/pull/884
-    (fetchpatch {
-      url = "https://github.com/irrdnet/irrd/commit/4fb6e9b50d65729aff2d0a94c2e9b4e2daadea85.patch";
-      hash = "sha256-DcE6VZfJkbHnPiEdYDpXea7S/8P0SmdvvJ42hywnpf0=";
-    })
-  ];
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
-
-  nativeCheckInputs = [
-    git
-    redis
-    postgresql
-    postgresqlTestHook
-  ] ++ (with py.pkgs; [
-    pytest-asyncio
-    pytest-freezegun
-    pytestCheckHook
-    smtpdfix
-  ]);
-
-  propagatedBuildInputs = with py.pkgs; [
-    python-gnupg
-    passlib
-    bcrypt
-    ipy
-    ordered-set
-    beautifultable
-    pyyaml
-    datrie
-    setproctitle
-    python-daemon
-    pid
-    py.pkgs.redis
-    hiredis
-    coredis
-    requests
-    pytz
-    ariadne
-    uvicorn
-    starlette
-    psutil
-    asgiref
-    pydantic
-    typing-extensions
-    py-radix-sr
-    psycopg2
-    sqlalchemy
-    alembic
-    ujson
-    wheel
-    websockets
-    limits
-    factory-boy
-    webauthn
-    wtforms
-    imia
-    starlette-wtf
-    zxcvbn
-    pyotp
-    asgi-logger
-    wtforms-bootstrap5
-    email-validator
-  ] ++ py.pkgs.uvicorn.optional-dependencies.standard;
-
-  preCheck = ''
-    redis-server &
-    REDIS_PID=$!
-
-    while ! redis-cli --scan ; do
-      echo waiting for redis
-      sleep 1
-    done
-
-    export SMTPD_HOST=127.0.0.1
-    export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
-    export IRRD_REDIS_URL="redis://localhost/1"
-  '';
-
-  # required for test_object_writing_and_status_checking
-  postgresqlTestSetupPost = ''
-    echo "track_commit_timestamp=on" >> $PGDATA/postgresql.conf
-    pg_ctl restart
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
-  '';
-
-  # skip tests that require internet access
-  disabledTests = [
-    "test_020_dash_o_noop"
-    "test_050_non_json_response"
-  ];
-
-  meta = with lib; {
-    changelog = "https://irrd.readthedocs.io/en/v${version}/releases/";
-    description = "An Internet Routing Registry database server, processing IRR objects in the RPSL format";
-    license = licenses.mit;
-    homepage = "https://github.com/irrdnet/irrd";
-    maintainers = teams.wdz.members;
-    broken = true; # last successful build 2023-10-21
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f166323c3d17..4f1438f2ced9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9247,8 +9247,6 @@ with pkgs;
 
   iroh = callPackage ../applications/networking/iroh { };
 
-  irrd = callPackage ../servers/misc/irrd { };
-
   ised = callPackage ../tools/misc/ised { };
 
   isl = isl_0_20;
