From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.flask-security: rename from flask-security-too
Date: Mon, 26 Aug 2024 22:57:35 +0000
Message-ID: <337583.patch.a5fa51015c7e@nixpkgs.nixlore.dev>
In-Reply-To: <337583@nixpkgs.nixlore.dev>
References: <337583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337583/commits/a5fa51015c7e10500fc4c5d01280e8a5f5e57b4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/pallets-eco/flask-security/blob/main/README.rst#notes-on-this-repo
---
 .../flask-security-too/default.nix            | 132 ------------------
 .../python-modules/flask-security/default.nix | 132 ++++++++++++++++++
 pkgs/tools/admin/pgadmin/default.nix          |   2 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 5 files changed, 135 insertions(+), 134 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flask-security-too/default.nix
 create mode 100644 pkgs/development/python-modules/flask-security/default.nix

diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
deleted file mode 100644
index 98eb55379493..000000000000
--- a/pkgs/development/python-modules/flask-security-too/default.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  setuptools,
-
-  # extras: babel
-  babel,
-  flask-babel,
-
-  # extras: common
-  bcrypt,
-  bleach,
-  flask-mailman,
-
-  # extras: fsqla
-  flask-sqlalchemy,
-  sqlalchemy,
-  sqlalchemy-utils,
-
-  # extras: mfa
-  cryptography,
-  phonenumbers,
-  webauthn,
-  qrcode,
-
-  # propagates
-  email-validator,
-  flask,
-  flask-login,
-  flask-principal,
-  flask-wtf,
-  passlib,
-  importlib-resources,
-  wtforms,
-
-  # tests
-  argon2-cffi,
-  freezegun,
-  mongoengine,
-  mongomock,
-  peewee,
-  pony,
-  pytestCheckHook,
-  zxcvbn,
-}:
-
-buildPythonPackage rec {
-  pname = "flask-security-too";
-  version = "5.5.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    pname = "flask_security_too";
-    inherit version;
-    hash = "sha256-nuYOqKgH3Wfk2IFEDUhWUB6aP1xZ+c4DK7n0zB01TSk=";
-  };
-
-  build-system = [ setuptools ];
-
-  # flask-login>=0.6.2 not satisfied by version 0.7.0.dev0
-  pythonRelaxDeps = [ "flask-login" ];
-
-  dependencies = [
-    email-validator
-    flask
-    flask-login
-    flask-principal
-    flask-wtf
-    passlib
-    importlib-resources
-    wtforms
-  ];
-
-  passthru.optional-dependencies = {
-    babel = [
-      babel
-      flask-babel
-    ];
-    common = [
-      bcrypt
-      bleach
-      flask-mailman
-    ];
-    fsqla = [
-      flask-sqlalchemy
-      sqlalchemy
-      sqlalchemy-utils
-    ];
-    mfa = [
-      cryptography
-      phonenumbers
-      webauthn
-      qrcode
-    ];
-  };
-
-  nativeCheckInputs =
-    [
-      argon2-cffi
-      freezegun
-      mongoengine
-      mongomock
-      peewee
-      pony
-      pytestCheckHook
-      zxcvbn
-      freezegun
-    ]
-    ++ passthru.optional-dependencies.babel
-    ++ passthru.optional-dependencies.common
-    ++ passthru.optional-dependencies.fsqla
-    ++ passthru.optional-dependencies.mfa;
-
-  disabledTests = [
-    # needs /etc/resolv.conf
-    "test_login_email_whatever"
-  ];
-
-  pythonImportsCheck = [ "flask_security" ];
-
-  meta = with lib; {
-    changelog = "https://github.com/Flask-Middleware/flask-security/blob/${version}/CHANGES.rst";
-    homepage = "https://github.com/Flask-Middleware/flask-security";
-    description = "Simple security for Flask apps (fork)";
-    license = licenses.mit;
-    maintainers = with maintainers; [ gador ];
-  };
-}
diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
new file mode 100644
index 000000000000..dbb611a9c683
--- /dev/null
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+
+  # extras: babel
+  babel,
+  flask-babel,
+
+  # extras: common
+  bcrypt,
+  bleach,
+  flask-mailman,
+
+  # extras: fsqla
+  flask-sqlalchemy,
+  sqlalchemy,
+  sqlalchemy-utils,
+
+  # extras: mfa
+  cryptography,
+  phonenumbers,
+  webauthn,
+  qrcode,
+
+  # propagates
+  email-validator,
+  flask,
+  flask-login,
+  flask-principal,
+  flask-wtf,
+  passlib,
+  importlib-resources,
+  wtforms,
+
+  # tests
+  argon2-cffi,
+  freezegun,
+  mongoengine,
+  mongomock,
+  peewee,
+  pony,
+  pytestCheckHook,
+  zxcvbn,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-security";
+  version = "5.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "flask_security_too";
+    inherit version;
+    hash = "sha256-nuYOqKgH3Wfk2IFEDUhWUB6aP1xZ+c4DK7n0zB01TSk=";
+  };
+
+  build-system = [ setuptools ];
+
+  # flask-login>=0.6.2 not satisfied by version 0.7.0.dev0
+  pythonRelaxDeps = [ "flask-login" ];
+
+  dependencies = [
+    email-validator
+    flask
+    flask-login
+    flask-principal
+    flask-wtf
+    passlib
+    importlib-resources
+    wtforms
+  ];
+
+  passthru.optional-dependencies = {
+    babel = [
+      babel
+      flask-babel
+    ];
+    common = [
+      bcrypt
+      bleach
+      flask-mailman
+    ];
+    fsqla = [
+      flask-sqlalchemy
+      sqlalchemy
+      sqlalchemy-utils
+    ];
+    mfa = [
+      cryptography
+      phonenumbers
+      webauthn
+      qrcode
+    ];
+  };
+
+  nativeCheckInputs =
+    [
+      argon2-cffi
+      freezegun
+      mongoengine
+      mongomock
+      peewee
+      pony
+      pytestCheckHook
+      zxcvbn
+      freezegun
+    ]
+    ++ passthru.optional-dependencies.babel
+    ++ passthru.optional-dependencies.common
+    ++ passthru.optional-dependencies.fsqla
+    ++ passthru.optional-dependencies.mfa;
+
+  disabledTests = [
+    # needs /etc/resolv.conf
+    "test_login_email_whatever"
+  ];
+
+  pythonImportsCheck = [ "flask_security" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pallets-eco/flask-security/blob/${version}/CHANGES.rst";
+    homepage = "https://github.com/pallets-eco/flask-security";
+    description = "Quickly add security features to your Flask application";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gador ];
+  };
+}
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 6e45cafdc340..4325040dd683 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -173,7 +173,7 @@ pythonPackages.buildPythonApplication rec {
     python-dateutil
     sqlalchemy
     itsdangerous
-    flask-security-too
+    flask-security
     bcrypt
     cryptography
     sshtunnel
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index da0bc901b89a..d210b6970090 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -195,6 +195,7 @@ mapAliases ({
   flask_principal = flask-principal; # added 2023-08-23
   flask-restplus = throw "flask-restplus is no longer maintained, use flask-restx instead"; # added 2023-02-21
   flask_script = flask-script; # added 2023-08-23
+  flask-security-too = flask-security; # added 2024-08-26
   flask_sqlalchemy = flask-sqlalchemy; # added 2022-07-20
   flask_testing = flask-testing; # added 2022-04-25
   flask_wtf = flask-wtf; # added 2022-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fca1b3036eb..3155021c1c0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4512,7 +4512,7 @@ self: super: with self; {
 
   flask-session-captcha = callPackage ../development/python-modules/flask-session-captcha { };
 
-  flask-security-too = callPackage ../development/python-modules/flask-security-too { };
+  flask-security = callPackage ../development/python-modules/flask-security { };
 
   flask-silk = callPackage ../development/python-modules/flask-silk { };
 
