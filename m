From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] python3Packages.django-signal-webhooks: init at 0.3.0
Date: Sat, 09 Nov 2024 20:02:10 +0000
Message-ID: <354836.patch.34fc43c99066@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/34fc43c99066c5e630d4ed68339d3e3711306671
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-signal-webhooks/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-signal-webhooks/default.nix

diff --git a/pkgs/development/python-modules/django-signal-webhooks/default.nix b/pkgs/development/python-modules/django-signal-webhooks/default.nix
new file mode 100644
index 000000000000..e8acce6cda4b
--- /dev/null
+++ b/pkgs/development/python-modules/django-signal-webhooks/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  asgiref,
+  httpx,
+  cryptography,
+  django-settings-holder,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+  djangorestframework,
+}:
+
+buildPythonPackage rec {
+  pname = "django-signal-webhooks";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-signal-webhooks";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ag2cCKG9IayKh2bHv/bS0na/c6FgyDnQcOwUc6TWr9A=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    asgiref
+    cryptography
+    django
+    django-settings-holder
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    freezegun
+    djangorestframework
+  ];
+
+  disabledTests = [
+    # Require network access
+    "test_webhook__single_webhook__sending_timeout"
+    "test_webhook__multiple_webhooks__sending_timeout"
+    "test_webhook_e2e__single_webhook__timeout"
+    "test_webhook_e2e__single_webhook__ngrok"
+    "test_webhook_api__exists"
+    # TypeErorr: 'str' object is not callable
+    "test_webhook__custom_setup"
+  ];
+
+  # Cannot do pythonImportsCheck as it requires Django settings to be configured.
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-signal-webhooks/releases/tag/v${version}";
+    description = "Add webhooks to django using signals";
+    homepage = "https://github.com/MrThearMan/django-signal-webhooks";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 604914ad8724..81653faeeebb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3647,6 +3647,8 @@ self: super: with self; {
 
   django-settings-holder = callPackage ../development/python-modules/django-settings-holder { };
 
+  django-signal-webhooks = callPackage ../development/python-modules/django-signal-webhooks { };
+
   django-silk = callPackage ../development/python-modules/django-silk { };
 
   django-simple-captcha = callPackage ../development/python-modules/django-simple-captcha { };
