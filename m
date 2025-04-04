From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-phonenumber-field: build locale files
Date: Fri, 04 Apr 2025 08:04:38 +0000
Message-ID: <395958.patch.46b20f3f1736@nixpkgs.nixlore.dev>
In-Reply-To: <395958@nixpkgs.nixlore.dev>
References: <395958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395958/commits/46b20f3f17369d3a02ec2b504ff1d831bc6b8e57
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-phonenumber-field/default.nix    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index 53435de1b101..1890a3b70bc0 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -5,6 +5,7 @@
   django,
   djangorestframework,
   fetchFromGitHub,
+  gettext,
   phonenumbers,
   phonenumberslite,
   python,
@@ -39,12 +40,18 @@ buildPythonPackage rec {
     djangorestframework
   ];
 
+  nativeBuildInputs = [ gettext ];
+
   pythonImportsCheck = [ "phonenumber_field" ];
 
   checkPhase = ''
     ${python.interpreter} -m django test --settings tests.settings
   '';
 
+  preBuild = ''
+    ${python.interpreter} -m django compilemessages
+  '';
+
   optional-dependencies = {
     phonenumbers = [ phonenumbers ];
     phonenumberslite = [ phonenumberslite ];
