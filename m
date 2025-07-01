From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-pgtrigger: init at 4.15.3
Date: Tue, 01 Jul 2025 21:24:51 +0000
Message-ID: <421616.patch.c7f8cbc4c166@nixpkgs.nixlore.dev>
In-Reply-To: <421616@nixpkgs.nixlore.dev>
References: <421616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421616/commits/c7f8cbc4c166ec1ce8f9f8f91df1ccc9bf22aa99
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-pgtrigger/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pgtrigger/default.nix

diff --git a/pkgs/development/python-modules/django-pgtrigger/default.nix b/pkgs/development/python-modules/django-pgtrigger/default.nix
new file mode 100644
index 000000000000..766cd20a2e79
--- /dev/null
+++ b/pkgs/development/python-modules/django-pgtrigger/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  psycopg2,
+}:
+
+buildPythonPackage rec {
+  pname = "django-pgtrigger";
+  version = "4.15.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AmbitionEng";
+    repo = "django-pgtrigger";
+    tag = version;
+    hash = "sha256-aFjg4rCWM1F2O1zDBVo2zN1LhOPN+UyIZphuTHMAjhQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    psycopg2
+  ];
+
+  pythonImportsCheck = [ "pgtrigger" ];
+
+  meta = {
+    description = "Write Postgres triggers for your Django models";
+    homepage = "https://github.com/Opus10/django-pgtrigger";
+    changelog = "https://github.com/Opus10/django-pgtrigger/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      raitobezarius
+      pyrox0
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99bd48ff7e05..f58f146e3215 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3927,6 +3927,8 @@ self: super: with self; {
 
   django-pglocks = callPackage ../development/python-modules/django-pglocks { };
 
+  django-pgtrigger = callPackage ../development/python-modules/django-pgtrigger { };
+
   django-phonenumber-field = callPackage ../development/python-modules/django-phonenumber-field { };
 
   django-picklefield = callPackage ../development/python-modules/django-picklefield { };
