From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.django-dynamic-preferences: disable tests on Python 3.12
Date: Mon, 27 May 2024 20:39:26 +0000
Message-ID: <315187.patch.40e096015646@nixpkgs.nixlore.dev>
In-Reply-To: <315187@nixpkgs.nixlore.dev>
References: <315187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315187/commits/40e096015646a738ab707f131f5792b0ada57e35
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure imports check for good measure.
---
 .../python-modules/django-dynamic-preferences/default.nix   | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/django-dynamic-preferences/default.nix b/pkgs/development/python-modules/django-dynamic-preferences/default.nix
index 3b97a3ad8367..28f9368de776 100644
--- a/pkgs/development/python-modules/django-dynamic-preferences/default.nix
+++ b/pkgs/development/python-modules/django-dynamic-preferences/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # dependencies
   django,
@@ -39,6 +40,11 @@ buildPythonPackage rec {
     pytest-django
   ];
 
+  pythonImportsCheck = [ "dynamic_preferences" ];
+
+  # Remove once https://github.com/agateblue/django-dynamic-preferences/issues/309 is fixed
+  doCheck = pythonOlder "3.12";
+
   env.DJANGO_SETTINGS = "tests.settings";
 
   meta = with lib; {
