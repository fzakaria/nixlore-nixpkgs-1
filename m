From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-pghistory: init at 3.7.0
Date: Tue, 01 Jul 2025 21:24:52 +0000
Message-ID: <421616.patch.5ea515a7eb13@nixpkgs.nixlore.dev>
In-Reply-To: <421616@nixpkgs.nixlore.dev>
References: <421616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421616/commits/5ea515a7eb1356dfcd58dc9c88d481ceb5acca85
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-pghistory/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pghistory/default.nix

diff --git a/pkgs/development/python-modules/django-pghistory/default.nix b/pkgs/development/python-modules/django-pghistory/default.nix
new file mode 100644
index 000000000000..34d2d4c5ec63
--- /dev/null
+++ b/pkgs/development/python-modules/django-pghistory/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  django,
+  django-pgtrigger,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "django-pghistory";
+  version = "3.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Opus10";
+    repo = "django-pghistory";
+    tag = "${version}";
+    hash = "sha256-HXnljqbLNnKqueDNDTEhKHNkm5FcQGsA54mdnk3rYNI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+    django-pgtrigger
+  ];
+
+  pythonImportsCheck = [ "pghistory" ];
+
+  meta = {
+    changelog = "https://github.com/Opus10/django-pghistory/releases/tag/${version}";
+    description = "History tracking for Django and Postgres";
+    homepage = "https://django-pghistory.readthedocs.io";
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f58f146e3215..4fb15aeaea8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3923,6 +3923,8 @@ self: super: with self; {
 
   django-pgactivity = callPackage ../development/python-modules/django-pgactivity { };
 
+  django-pghistory = callPackage ../development/python-modules/django-pghistory { };
+
   django-pglock = callPackage ../development/python-modules/django-pglock { };
 
   django-pglocks = callPackage ../development/python-modules/django-pglocks { };
