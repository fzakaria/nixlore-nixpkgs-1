From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] python312Packages.django-two-factor-auth: relax qrcode constraint
Date: Mon, 21 Oct 2024 22:29:20 +0000
Message-ID: <350361.patch.47a2622bf24a@nixpkgs.nixlore.dev>
In-Reply-To: <350361@nixpkgs.nixlore.dev>
References: <350361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350361/commits/47a2622bf24aa01420c6975ba38a1d9203757b05
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and some light modernization.
---
 .../python-modules/django-two-factor-auth/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
index 1a35580d19e5..91c78393be57 100644
--- a/pkgs/development/python-modules/django-two-factor-auth/default.nix
+++ b/pkgs/development/python-modules/django-two-factor-auth/default.nix
@@ -29,13 +29,14 @@ buildPythonPackage rec {
     hash = "sha256-Sr7L3ioeofyADHb1NSgs0GmVbzX7rro7yhhG9Gq6GJE=";
   };
 
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  pythonRelaxDeps = [ "django-phonenumber-field" ];
+  pythonRelaxDeps = [
+    "django-phonenumber-field"
+    "qrcode"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django
     django-formtools
     django-otp
