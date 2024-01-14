From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pytest-django: drop pytest-xdist
Date: Sun, 14 Jan 2024 23:48:41 +0000
Message-ID: <281041.patch.3327390efee9@nixpkgs.nixlore.dev>
In-Reply-To: <281041@nixpkgs.nixlore.dev>
References: <281041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281041/commits/3327390efee9dee3b016ecabb0cb26dc52c8f59f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A handful of tests fails because of this.
One of the errors is: django.db.utils.OperationalError: no such table: app_item
which suggests that the tests in general don't work in parallel.

I don't think that worked since 843ea199a316541433f9de059da8257f1722acc2

see also issue tracker https://github.com/pytest-dev/pytest-django/issues/867
---
 pkgs/development/python-modules/pytest-django/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
index a9c8743badf8..a7f2e38f3362 100644
--- a/pkgs/development/python-modules/pytest-django/default.nix
+++ b/pkgs/development/python-modules/pytest-django/default.nix
@@ -7,7 +7,6 @@
 , django-configurations
 , pytest
 , pytestCheckHook
-, pytest-xdist
 }:
 buildPythonPackage rec {
   pname = "pytest-django";
@@ -35,7 +34,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     django-configurations
     pytestCheckHook
-    pytest-xdist
   ];
 
   preCheck = ''
