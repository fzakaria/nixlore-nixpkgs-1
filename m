From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django-organizations: init at 2.4.1
Date: Sat, 27 Apr 2024 14:36:55 +0000
Message-ID: <307231.patch.f276843c45ab@nixpkgs.nixlore.dev>
In-Reply-To: <307231@nixpkgs.nixlore.dev>
References: <307231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307231/commits/f276843c45abf2951f763de75cf8416a26f5a839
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
index 21d881d64262..ecdc06bdc1d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3262,6 +3262,8 @@ self: super: with self; {
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
+  django-organizations = callPackage ../development/python-modules/django-organizations { };
+
   django-otp = callPackage ../development/python-modules/django-otp { };
 
   django-paintstore = callPackage ../development/python-modules/django-paintstore { };
