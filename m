From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-allauth-2fa: drop
Date: Sat, 15 Feb 2025 20:15:31 +0000
Message-ID: <382406.patch.36968c7692f0@nixpkgs.nixlore.dev>
In-Reply-To: <382406@nixpkgs.nixlore.dev>
References: <382406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382406/commits/36968c7692f0321fdfd4e1750fa008a4ece07457
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

django-allauth-2fa was unused, incompatible with the currently packaged
django-allauth version and django-allauth now supports 2fa itself.

> and the release notes encourage to switch to allauth
https://github.com/valohai/django-allauth-2fa/issues/189#issuecomment-2594667805
---
 .../django-allauth-2fa/default.nix            | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-allauth-2fa/default.nix

diff --git a/pkgs/development/python-modules/django-allauth-2fa/default.nix b/pkgs/development/python-modules/django-allauth-2fa/default.nix
deleted file mode 100644
index 09eb74e709e5..000000000000
--- a/pkgs/development/python-modules/django-allauth-2fa/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  django,
-  django-allauth,
-  django-otp,
-  fetchFromGitHub,
-  pythonOlder,
-  qrcode,
-  hatchling,
-}:
-
-buildPythonPackage rec {
-  pname = "django-allauth-2fa";
-  version = "0.12.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "valohai";
-    repo = "django-allauth-2fa";
-    tag = "v${version}";
-    hash = "sha256-hVPIqy3vpRXTYTGRXEE5wg0oPyhLlm37fM9wn7xRYys=";
-  };
-
-  nativeBuildInputs = [ hatchling ];
-
-  propagatedBuildInputs = [
-    django
-    django-allauth
-    django-otp
-    qrcode
-  ];
-
-  pythonImportsCheck = [ "allauth_2fa" ];
-
-  meta = with lib; {
-    description = "django-allauth-2fa adds two-factor authentication to django-allauth";
-    homepage = "https://github.com/valohai/django-allauth-2fa";
-    changelog = "https://github.com/valohai/django-allauth-2fa/releases/tag/${src.tag}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ derdennisop ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7b137df6efd3..583a938afd5a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -158,6 +158,7 @@ mapAliases ({
   distutils_extra = distutils-extra; # added 2023-10-12
   digital-ocean = python-digitalocean; # addad 2024-04-12
   djangorestframework-jwt = drf-jwt; # added 2021-07-20
+  django-allauth-2fa = throw "django-allauth-2fa was removed because it was unused and django-allauth now contains 2fa logic itself."; # added 2025-02-15
   django-sampledatahelper = throw "django-sampledatahelper was removed because it is no longer compatible to latest Django version"; # added 2022-07-18
   django_2 = throw "Django 2 has reached it's projected EOL in 2022/04 and has therefore been removed."; # added 2022-03-05
   django_appconf = django-appconf; # added 2022-03-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3e04032c2d9..3a67a8579624 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3418,8 +3418,6 @@ self: super: with self; {
 
   django-allauth = callPackage ../development/python-modules/django-allauth { };
 
-  django-allauth-2fa = callPackage ../development/python-modules/django-allauth-2fa { };
-
   django-anymail = callPackage ../development/python-modules/django-anymail { };
 
   django-annoying = callPackage ../development/python-modules/django-annoying { };
