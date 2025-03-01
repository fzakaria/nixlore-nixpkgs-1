From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python3Packages.django-organizations: init at 2.4.1
Date: Sat, 01 Mar 2025 09:10:19 +0000
Message-ID: <386013.patch.2fb744732947@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/2fb744732947c998cb52478db1c7d6d5305cb10a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 .../django-organizations/default.nix          | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-organizations/default.nix

diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
new file mode 100644
index 000000000000..54835ce3d366
--- /dev/null
+++ b/pkgs/development/python-modules/django-organizations/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  django,
+  django-extensions,
+  pytest-django,
+  pytestCheckHook,
+  mock,
+  mock-django,
+  django-autoslug,
+}:
+
+buildPythonPackage rec {
+  pname = "django-organizations";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bennylope";
+    repo = "django-organizations";
+    tag = version;
+    hash = "sha256-lgri6CCITp1oYCwpH8vrUglphXOmwZ3KX5G/L29akrs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    django-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+    mock
+    mock-django
+    django-autoslug
+  ];
+
+  pythonImportsCheck = [ "organizations" ];
+
+  meta = {
+    description = "Multi-user accounts for Django projects";
+    homepage = "https://github.com/bennylope/django-organizations";
+    changelog = "https://github.com/bennylope/django-organizations/blob/${version}/HISTORY.rst";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27d4256f05de..eff00901bcb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3622,6 +3622,8 @@ self: super: with self; {
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
+  django-organizations = callPackage ../development/python-modules/django-organizations { };
+
   django-otp = callPackage ../development/python-modules/django-otp { };
 
   django-otp-webauthn = callPackage ../development/python-modules/django-otp-webauthn { };
