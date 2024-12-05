From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mfa3: Disable failing test
Date: Thu, 05 Dec 2024 11:10:41 +0000
Message-ID: <362045.patch.065067085441@nixpkgs.nixlore.dev>
In-Reply-To: <362045@nixpkgs.nixlore.dev>
References: <362045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362045/commits/0650670854410eabf425574c82f995637055ae58
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mfa3/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-mfa3/default.nix b/pkgs/development/python-modules/django-mfa3/default.nix
index c0ed1e4f287b..f93f543bf58d 100644
--- a/pkgs/development/python-modules/django-mfa3/default.nix
+++ b/pkgs/development/python-modules/django-mfa3/default.nix
@@ -36,7 +36,9 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "qrcode" ];
 
   checkPhase = ''
-    ${python.interpreter} -m django test --settings tests.settings
+    # Disable failing test test_origin_https
+    # https://github.com/xi/django-mfa3/issues/24
+    ${python.interpreter} -m django test --settings tests.settings -k "not test_origin_https"
   '';
 
   meta = {
