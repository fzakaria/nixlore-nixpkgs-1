From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.django-celery-beat: relax django constraint
Date: Wed, 04 Sep 2024 01:02:03 +0000
Message-ID: <339378.patch.9c998cf85dbd@nixpkgs.nixlore.dev>
In-Reply-To: <339378@nixpkgs.nixlore.dev>
References: <339378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339378/commits/9c998cf85dbda254595bfc5190f9306115a31151
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-celery-beat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
index a66912ee09fc..df4cc45bb0f4 100644
--- a/pkgs/development/python-modules/django-celery-beat/default.nix
+++ b/pkgs/development/python-modules/django-celery-beat/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
+  pythonRelaxDeps = [ "django" ];
+
   propagatedBuildInputs = [
     cron-descriptor
     python-crontab
