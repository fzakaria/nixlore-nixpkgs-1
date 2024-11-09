From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] python3Packages.django-settings-holder: init at 0.2.0
Date: Sat, 09 Nov 2024 20:02:09 +0000
Message-ID: <354836.patch.7eb4334a4883@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/7eb4334a48833a5b436ce6fde784efbef0b5b9e0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-settings-holder/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-settings-holder/default.nix

diff --git a/pkgs/development/python-modules/django-settings-holder/default.nix b/pkgs/development/python-modules/django-settings-holder/default.nix
new file mode 100644
index 000000000000..668154ac0f5b
--- /dev/null
+++ b/pkgs/development/python-modules/django-settings-holder/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+}:
+
+buildPythonPackage rec {
+  pname = "django-settings-holder";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-settings-holder";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9mvoCZDjZ5/3NtWXXzfCyuKJcIwnSHCt7UBh093OjoU=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django
+    pytest-django
+    freezegun
+  ];
+
+  pythonImportsCheck = [ "settings_holder" ];
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-settings-holder/releases/tag/v${version}";
+    description = "Object that allows settings to be accessed with attributes";
+    homepage = "https://github.com/MrThearMan/django-settings-holder";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d44321e85813..604914ad8724 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3645,6 +3645,8 @@ self: super: with self; {
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
 
+  django-settings-holder = callPackage ../development/python-modules/django-settings-holder { };
+
   django-silk = callPackage ../development/python-modules/django-silk { };
 
   django-simple-captcha = callPackage ../development/python-modules/django-simple-captcha { };
