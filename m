From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-simple-captcha: 0.6.1 -> 0.6.2
Date: Sun, 09 Mar 2025 12:20:55 +0000
Message-ID: <388421.patch.57ebadd5d255@nixpkgs.nixlore.dev>
In-Reply-To: <388421@nixpkgs.nixlore.dev>
References: <388421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388421/commits/57ebadd5d25573bec50d55bd7947f8dcdc726cf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-simple-captcha/default.nix      | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
index a1ca4dd18696..210f1005bb58 100644
--- a/pkgs/development/python-modules/django-simple-captcha/default.nix
+++ b/pkgs/development/python-modules/django-simple-captcha/default.nix
@@ -9,7 +9,6 @@
   # dependencies
   django,
   django-ranged-response,
-  djangorestframework,
   pillow,
 
   # tests
@@ -21,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "django-simple-captcha";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mbi";
     repo = "django-simple-captcha";
     tag = "v${version}";
-    hash = "sha256-2/DDiGvQmNoC8SJabngt8RaHHo48ZDD+62Gb39aeCsg=";
+    hash = "sha256-hOvZQCAAlMYaNpAN+junhfgWej92shto7ejhKUPqbX0=";
   };
 
   build-system = [ setuptools ];
@@ -37,7 +36,6 @@ buildPythonPackage rec {
     django
     pillow
     django-ranged-response
-    djangorestframework
   ];
 
   nativeCheckInputs = [
@@ -58,7 +56,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Customizable Django application to add captcha images to any Django form";
     homepage = "https://github.com/mbi/django-simple-captcha";
-    changelog = "https://github.com/mbi/django-simple-captcha/blob/v${version}/CHANGES";
+    changelog = "https://github.com/mbi/django-simple-captcha/blob/${src.tag}/CHANGES";
     license = licenses.mit;
     maintainers = with maintainers; [
       mrmebelman
