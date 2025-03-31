From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python312Packages.swh-storage: init at 3.1.0
Date: Mon, 31 Mar 2025 16:37:24 +0000
Message-ID: <394954.patch.387987c50fa9@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/387987c50fa9fbfa10aa02d70b1ee1d2665b6f02
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swh/package.nix               |   1 +
 .../python-modules/swh-storage/default.nix    | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/swh-storage/default.nix

diff --git a/pkgs/by-name/sw/swh/package.nix b/pkgs/by-name/sw/swh/package.nix
index 6375ca0c6bd0..d17d5d6aee7c 100644
--- a/pkgs/by-name/sw/swh/package.nix
+++ b/pkgs/by-name/sw/swh/package.nix
@@ -6,6 +6,7 @@
     python3Packages.swh-model
     python3Packages.swh-objstorage
     python3Packages.swh-scanner
+    python3Packages.swh-storage
     python3Packages.swh-web-client
   ],
 }:
diff --git a/pkgs/development/python-modules/swh-storage/default.nix b/pkgs/development/python-modules/swh-storage/default.nix
new file mode 100644
index 000000000000..01806be6b4b8
--- /dev/null
+++ b/pkgs/development/python-modules/swh-storage/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  setuptools-scm,
+  backports-entry-points-selectable,
+  cassandra-driver,
+  click,
+  deprecated,
+  flask,
+  iso8601,
+  mypy-extensions,
+  psycopg,
+  redis,
+  tenacity,
+  swh-core,
+  swh-model,
+  swh-objstorage,
+  postgresql,
+  postgresqlTestHook,
+  pytest-aiohttp,
+  pytest-mock,
+  pytest-postgresql,
+  pytest-shared-session-scope,
+  pytest-xdist,
+  pytestCheckHook,
+  swh-journal,
+}:
+
+buildPythonPackage rec {
+  pname = "swh-storage";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.softwareheritage.org";
+    group = "swh";
+    owner = "devel";
+    repo = "swh-storage";
+    tag = "v${version}";
+    hash = "sha256-Bxwc8OccmqadLjHtmhToHBYHGkD7Fw3Cl3go9VLV/Bs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    backports-entry-points-selectable
+    cassandra-driver
+    click
+    deprecated
+    flask
+    iso8601
+    mypy-extensions
+    psycopg
+    redis
+    tenacity
+    swh-core
+    swh-model
+    swh-objstorage
+  ] ++ psycopg.optional-dependencies.pool;
+
+  pythonImportsCheck = [ "swh.storage" ];
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    pytest-aiohttp
+    pytest-mock
+    pytest-postgresql
+    pytest-shared-session-scope
+    pytest-xdist
+    pytestCheckHook
+    swh-journal
+  ];
+
+  disabledTestPaths = [
+    # E       fixture 'redisdb' not found
+    "swh/storage/tests/test_replay.py"
+    # Unable to setup the local Cassandra database
+    "swh/storage/tests/test_cassandra.py"
+    "swh/storage/tests/test_cassandra_converters.py"
+    "swh/storage/tests/test_cassandra_diagram.py"
+    "swh/storage/tests/test_cassandra_migration.py"
+    "swh/storage/tests/test_cassandra_ttl.py"
+    "swh/storage/tests/test_cli_cassandra.py"
+    # Failing tests
+    "swh/storage/tests/test_cli_object_references.py"
+  ];
+
+  meta = {
+    description = "Abstraction layer over the archive, allowing to access all stored source code artifacts as well as their metadata";
+    homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-storage";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 125e52d3f3dc..12fd90e184fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16673,6 +16673,8 @@ self: super: with self; {
 
   swh-scanner = callPackage ../development/python-modules/swh-scanner { };
 
+  swh-storage = callPackage ../development/python-modules/swh-storage { };
+
   swh-web-client = callPackage ../development/python-modules/swh-web-client { };
 
   swift = callPackage ../development/python-modules/swift { };
