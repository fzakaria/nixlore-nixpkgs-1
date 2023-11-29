From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.django-auditlog: init at 2.2.2
Date: Wed, 29 Nov 2023 20:33:15 +0000
Message-ID: <271025.patch.496167b6324e@nixpkgs.nixlore.dev>
In-Reply-To: <271025@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025/commits/496167b6324e1b482290adff1157451a7afda1a3
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-auditlog/default.nix               | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-auditlog/default.nix

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
new file mode 100644
index 000000000000..fa52f1b3d59c
--- /dev/null
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, django
+, python-dateutil
+, freezegun
+, psycopg2
+, postgresql
+, postgresqlTestHook
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "django-auditlog";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-QHSGqtpkOgltAg+RlG/Ik3DfEjtSWt45sqlD+Zw4Bh0=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    django
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    psycopg2
+    postgresql
+    postgresqlTestHook
+  ];
+
+  postgresqlTestUserOptions = "LOGIN SUPERUSER";
+
+  checkPhase = ''
+    runHook preCheck
+
+    TEST_DB_USER=$PGUSER \
+    TEST_DB_HOST=$PGHOST \
+    ${python.interpreter} runtests.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "auditlog" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/jazzband/django-auditlog/blob/v${version}/CHANGELOG.md";
+    description = "A Django app that keeps a log of changes made to an object";
+    downloadPage = "https://github.com/jazzband/django-auditlog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leona ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ab0f26e4204..83711deeaae2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2922,6 +2922,8 @@ self: super: with self; {
 
   django-appconf = callPackage ../development/python-modules/django-appconf { };
 
+  django-auditlog = callPackage ../development/python-modules/django-auditlog { };
+
   django-auth-ldap = callPackage ../development/python-modules/django-auth-ldap { };
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
