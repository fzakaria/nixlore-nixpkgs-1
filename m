From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.django-fsm: fix Python parameter
Date: Mon, 31 Mar 2025 08:02:46 +0000
Message-ID: <394838.patch.73def4bb82c1@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838/commits/73def4bb82c1c8a345e515f225f237c70464a252
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-fsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-fsm/default.nix b/pkgs/development/python-modules/django-fsm/default.nix
index 708d92c05eb6..a08620117fc6 100644
--- a/pkgs/development/python-modules/django-fsm/default.nix
+++ b/pkgs/development/python-modules/django-fsm/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   django,
-  python3,
+  python,
   django-guardian,
 }:
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   checkInputs = [ django-guardian ];
 
   checkPhase = ''
-    ${python3.interpreter} tests/manage.py test
+    ${python.interpreter} tests/manage.py test
   '';
 
   pythonImportsCheck = [ "django_fsm" ];
