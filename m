From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sqlalchemy-i18n: mark as broken
Date: Mon, 13 Jan 2025 04:45:55 +0000
Message-ID: <373360.patch.aee6355d786f@nixpkgs.nixlore.dev>
In-Reply-To: <373360@nixpkgs.nixlore.dev>
References: <373360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373360/commits/aee6355d786fd430bf6493b3e4b24ee9eb2c9615
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-continuum/default.nix          | 19 ++++++++++++++-----
 .../sqlalchemy-i18n/default.nix               |  2 ++
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
index 77452fbccde6..501486e5059b 100644
--- a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
@@ -42,11 +42,20 @@ buildPythonPackage rec {
     i18n = [ sqlalchemy-i18n ];
   };
 
-  nativeCheckInputs = [
-    psycopg2
-    pymysql
-    pytestCheckHook
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+  nativeCheckInputs =
+    [
+      psycopg2
+      pymysql
+      pytestCheckHook
+    ]
+    ++ optional-dependencies.flask
+    ++ optional-dependencies.flask-login
+    ++ optional-dependencies.flask-sqlalchemy;
+
+  disabledTestPaths = [
+    # requires sqlalchemy-i18n, which is incompatible with sqlalchemy>=2
+    "tests/test_i18n.py"
+  ];
 
   preCheck = ''
     # Indicate tests that we don't have a database server at hand
diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
index 65a9d6ef1410..172e1f352658 100644
--- a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
@@ -49,5 +49,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/kvesteri/sqlalchemy-i18n";
     description = "Internationalization extension for SQLAlchemy models";
     license = lib.licenses.bsd3;
+    # sqlalchemy.exc.InvalidRequestError: The 'sqlalchemy.orm.mapper()' function is removed as of SQLAlchemy 2.0.
+    broken = lib.versionAtLeast sqlalchemy.version "2";
   };
 }
