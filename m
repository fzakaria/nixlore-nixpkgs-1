From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-allauth: fix cross build
Date: Wed, 16 Apr 2025 10:59:25 +0000
Message-ID: <399169.patch.a4986116c52a@nixpkgs.nixlore.dev>
In-Reply-To: <399169@nixpkgs.nixlore.dev>
References: <399169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399169/commits/a4986116c52a5b8b017fbd6215f06de9193f5ad3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 504ed1cb9136..14341ea1ce5e 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
   ];
 
   preBuild = ''
-    ${python.interpreter} -m django compilemessages
+    ${python.pythonOnBuildForHost.interpreter} -m django compilemessages
   '';
 
   optional-dependencies = {
