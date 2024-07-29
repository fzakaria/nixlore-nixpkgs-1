From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.sqlalchemy-migrate: drop
Date: Mon, 29 Jul 2024 13:08:32 +0000
Message-ID: <330855.patch.3e31525d6ebc@nixpkgs.nixlore.dev>
In-Reply-To: <330855@nixpkgs.nixlore.dev>
References: <330855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330855/commits/3e31525d6ebc24a0730821ce56ed897048883a2f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-migrate/default.nix            | 83 -------------------
 .../sqlalchemy-migrate/python3.11-comp.diff   | 13 ---
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sqlalchemy-migrate/default.nix
 delete mode 100644 pkgs/development/python-modules/sqlalchemy-migrate/python3.11-comp.diff

diff --git a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix b/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
deleted file mode 100644
index 93703010e592..000000000000
--- a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
-  python,
-  scripttest,
-  pytz,
-  pbr,
-  tempita,
-  decorator,
-  sqlalchemy,
-  six,
-  sqlparse,
-  testrepository,
-}:
-
-buildPythonPackage rec {
-  pname = "sqlalchemy-migrate";
-  version = "0.13.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1y0lcqii7b4vp7yh9dyxrl4i77hi8jkkw7d06mgdw2h458ljxh0b";
-  };
-
-  patches = [
-    # See: https://review.openstack.org/#/c/608382/
-    # https://github.com/openstack/sqlalchemy-migrate/pull/18
-    (fetchpatch {
-      url = "https://github.com/openstack/sqlalchemy-migrate/commit/a5d69a17d9354ec1a792493280f96484740cf7ff.patch";
-      sha256 = "1qyfq2m7w7xqf0r9bc2x42qcra4r9k9l9g1jy5j0fvlb6bvvjj07";
-    })
-    ./python3.11-comp.diff
-  ];
-
-  postPatch = ''
-    substituteInPlace test-requirements.txt \
-      --replace "ibm_db_sa>=0.3.0;python_version<'3.0'" "" \
-      --replace "ibm-db-sa-py3;python_version>='3.0'" "" \
-      --replace "tempest-lib>=0.1.0" "" \
-      --replace "testtools>=0.9.34,<0.9.36" "" \
-      --replace "pylint" ""
-  '';
-
-  nativeCheckInputs = [
-    scripttest
-    pytz
-    testrepository
-  ];
-  propagatedBuildInputs = [
-    pbr
-    tempita
-    decorator
-    sqlalchemy
-    six
-    sqlparse
-  ];
-
-  doCheck = !stdenv.isDarwin;
-
-  checkPhase = ''
-    export PATH=$PATH:$out/bin
-    echo sqlite:///__tmp__ > test_db.cfg
-    # depends on ibm_db_sa
-    rm migrate/tests/changeset/databases/test_ibmdb2.py
-    # wants very old testtools
-    rm migrate/tests/versioning/test_schema.py
-    # transient failures on py27
-    substituteInPlace migrate/tests/versioning/test_util.py --replace "test_load_model" "noop"
-    ${python.interpreter} setup.py test
-  '';
-
-  meta = with lib; {
-    homepage = "https://opendev.org/x/sqlalchemy-migrate";
-    description = "Schema migration tools for SQLAlchemy";
-    license = licenses.asl20;
-    maintainers = teams.openstack.members ++ (with maintainers; [ makefu ]);
-    broken = lib.versionAtLeast sqlalchemy.version "2.0.0";
-  };
-}
diff --git a/pkgs/development/python-modules/sqlalchemy-migrate/python3.11-comp.diff b/pkgs/development/python-modules/sqlalchemy-migrate/python3.11-comp.diff
deleted file mode 100644
index c8e201b0ca6d..000000000000
--- a/pkgs/development/python-modules/sqlalchemy-migrate/python3.11-comp.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/migrate/versioning/shell.py b/migrate/versioning/shell.py
-index 5fb86b1..fae0ce4 100644
---- a/migrate/versioning/shell.py
-+++ b/migrate/versioning/shell.py
-@@ -108,7 +108,7 @@ def main(argv=None, **kwargs):
-         parser.error("Invalid command %s" % command)
- 
-     parser.set_usage(inspect.getdoc(command_func))
--    f_args, f_varargs, f_kwargs, f_defaults = inspect.getargspec(command_func)
-+    f_args, f_varargs, f_kwargs, f_defaults, _, _, _ = inspect.getfullargspec(command_func)
-     for arg in f_args:
-         parser.add_option(
-             "--%s" % arg,
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9af93bd53e76..0b51733f49fd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -555,6 +555,7 @@ mapAliases ({
   sphinxcontrib_newsfeed = sphinxcontrib-newsfeed; # added 2023-07-20
   sphinxcontrib_plantuml = sphinxcontrib-plantuml; # added 2021-08-02
   sphinx-navtree = throw "sphinx-navtree has been removed since it is not compatible with sphinx 3.3 and unmaintained"; # added 2023-07-03
+  sqlalchemy-migrate = throw "sqlalchemy-migrate has been removed because it is abandoned upstream and incompatible with SQLAlchemy 2"; # added 2024-07-29
   sqlalchemy_migrate = sqlalchemy-migrate; # added 2021-10-28
   SQLAlchemy-ImageAttach = throw "sqlalchemy-imageattach has been removed as it is incompatible with sqlalchemy 1.4 and unmaintained"; # added 2022-04-23
   sqlsoup = throw "sqlsoup has been removed as it is incompatible with modern SQLAlchemy and unmaintained"; # added 2024-05-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43d0cf17b055..3d0d5b64ead7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14792,8 +14792,6 @@ self: super: with self; {
 
   sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield { };
 
-  sqlalchemy-migrate = callPackage ../development/python-modules/sqlalchemy-migrate { };
-
   sqlalchemy-mixins = callPackage ../development/python-modules/sqlalchemy-mixins { };
 
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
