From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python311Packages.django-organizations: init at 2.4.1
Date: Thu, 02 May 2024 23:21:49 +0000
Message-ID: <308647.patch.c5d611959d21@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/c5d611959d2189e3ac6854c08f78d90106bd975f
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-organizations/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-organizations/default.nix

diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
new file mode 100644
index 000000000000..c83a8344e2a8
--- /dev/null
+++ b/pkgs/development/python-modules/django-organizations/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, django
+, django-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "django-organizations";
+  version = "2.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bennylope";
+    repo = "django-organizations";
+    rev = version;
+    hash = "sha256-yCYb92YJRMaKZP9yW4xZz0LO5J7lxUsMWkAqfG8K8dc=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+    django-extensions
+  ];
+
+  pythonImportsCheck = [ "organizations" ];
+
+  meta = {
+    description = "Couple: Multi-user accounts for Django projects";
+    homepage = "https://github.com/bennylope/django-organizations";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd68571ef4b2..e04c976113a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3339,6 +3339,8 @@ self: super: with self; {
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
+  django-organizations = callPackage ../development/python-modules/django-organizations { };
+
   django-otp = callPackage ../development/python-modules/django-otp { };
 
   django-paintstore = callPackage ../development/python-modules/django-paintstore { };
