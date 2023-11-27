From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python311Packages.bonsai: 1.5.1 -> 1.5.2
Date: Mon, 27 Nov 2023 02:55:17 +0000
Message-ID: <270331.patch.5a232a0a70eb@nixpkgs.nixlore.dev>
In-Reply-To: <270331@nixpkgs.nixlore.dev>
References: <270331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270331/commits/5a232a0a70eb6c9bbf1af332c6505bbe9356801e
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noirello/bonsai/compare/v1.5.1...v1.5.2

Changelog: https://github.com/noirello/bonsai/blob/v1.5.2/CHANGELOG.rst
---
 pkgs/development/python-modules/bonsai/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/bonsai/default.nix b/pkgs/development/python-modules/bonsai/default.nix
index 3e9f553d9ef6..43c88c1c73a5 100644
--- a/pkgs/development/python-modules/bonsai/default.nix
+++ b/pkgs/development/python-modules/bonsai/default.nix
@@ -5,7 +5,6 @@
 , setuptools
 , cyrus_sasl
 , openldap
-, typing-extensions
 , gevent
 , tornado
 , trio
@@ -14,17 +13,17 @@
 
 buildPythonPackage rec {
   pname = "bonsai";
-  version = "1.5.1";
+  version = "1.5.2";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "bonsai";
     rev = "v${version}";
-    hash = "sha256-UR/Ds5famD8kuDa6IIIyEv45eJuAcoygXef8XE+5Cxk=";
+    hash = "sha256-h/PbwQ69fDcmUCazMtxXP1iE0fE1on+WoK+wYgQ9jLs=";
   };
 
   nativeBuildInputs = [
@@ -36,10 +35,6 @@ buildPythonPackage rec {
     openldap
   ];
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
-    typing-extensions
-  ];
-
   passthru.optional-dependencies = {
     gevent = [ gevent ];
     tornado = [ tornado ];
