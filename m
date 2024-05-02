From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python311Packages.django-rest-mfa: init at 1.2.2
Date: Thu, 02 May 2024 23:21:50 +0000
Message-ID: <308647.patch.aadd02c6c55a@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/aadd02c6c55a346081131ec2e786b8dbbf347e6e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-mfa/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rest-mfa/default.nix

diff --git a/pkgs/development/python-modules/django-rest-mfa/default.nix b/pkgs/development/python-modules/django-rest-mfa/default.nix
new file mode 100644
index 000000000000..d6fd91d73a77
--- /dev/null
+++ b/pkgs/development/python-modules/django-rest-mfa/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, poetry-core
+, djangorestframework
+, fido2
+, pyotp
+, user-agents
+}:
+
+buildPythonPackage rec {
+  pname = "django-rest-mfa";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "burke-software";
+    repo = "django-rest-mfa";
+    rev = "v${version}";
+    hash = "sha256-qXPHoV567adcSyeCuEvgvZJ+cZhDqq4WV2QSNoKcX88=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    djangorestframework
+    fido2
+    pyotp
+    user-agents
+  ];
+
+  pythonImportsCheck = [ "django_rest_mfa" ];
+
+  meta = {
+    description = "OTP and FIDO2 multi-factor authentication endpoints built with Django Rest Framework";
+    homepage = "https://gitlab.com/burke-software/django-rest-mfa";
+    changelog = "https://gitlab.com/burke-software/django-rest-mfa/-/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e04c976113a0..9bd864f14143 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3387,6 +3387,8 @@ self: super: with self; {
 
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
+  django-rest-mfa = callPackage ../development/python-modules/django-rest-mfa { };
+
   django-rest-polymorphic = callPackage ../development/python-modules/django-rest-polymorphic { };
 
   django-rest-registration = callPackage ../development/python-modules/django-rest-registration { };
