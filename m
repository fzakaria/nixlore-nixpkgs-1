From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] python312Packages.ring-doorbell: 0.9.5 -> 0.9.6
Date: Thu, 03 Oct 2024 02:49:34 +0000
Message-ID: <346048.patch.c61507cdc5d4@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/c61507cdc5d4680b107a100a1c02507cca980d68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tchellomello/python-ring-doorbell/blob/0.9.6/CHANGELOG.md
---
 .../development/python-modules/ring-doorbell/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
index 4bfbc9d1e54a..b417ea9269c9 100644
--- a/pkgs/development/python-modules/ring-doorbell/default.nix
+++ b/pkgs/development/python-modules/ring-doorbell/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "ring-doorbell";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "ring_doorbell";
     inherit version;
-    hash = "sha256-NnKcUr0SExXRDkNCIGU3LtwU1LIMAZzurn2Aoua1lzA=";
+    hash = "sha256-pSHsQ2bJ0zNk6eJfDERVFqZM/IWorL8HFFjnwnhaHhY=";
   };
 
   pythonRelaxDeps = [ "requests-oauthlib" ];
@@ -42,16 +42,13 @@ buildPythonPackage rec {
     aiofiles
     aiohttp
     asyncclick
+    firebase-messaging
     oauthlib
     pytz
     typing-extensions
     websockets
   ];
 
-  optional-dependencies = {
-    listen = [ firebase-messaging ];
-  };
-
   nativeCheckInputs = [
     aioresponses
     freezegun
