From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ring-doorbell: 0.9.3 -> 0.9.5
Date: Thu, 19 Sep 2024 20:40:20 +0000
Message-ID: <343118.patch.06953d177648@nixpkgs.nixlore.dev>
In-Reply-To: <343118@nixpkgs.nixlore.dev>
References: <343118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343118/commits/06953d1776487453998bf34fe6121b093e3d995c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tchellomello/python-ring-doorbell/blob/0.9.5/CHANGELOG.md
---
 .../python-modules/ring-doorbell/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
index 209ca7090cc7..4bfbc9d1e54a 100644
--- a/pkgs/development/python-modules/ring-doorbell/default.nix
+++ b/pkgs/development/python-modules/ring-doorbell/default.nix
@@ -8,8 +8,8 @@
   fetchPypi,
   firebase-messaging,
   freezegun,
+  hatchling,
   oauthlib,
-  poetry-core,
   pytest-asyncio,
   pytest-freezer,
   pytest-mock,
@@ -18,11 +18,12 @@
   pythonOlder,
   pytz,
   typing-extensions,
+  websockets,
 }:
 
 buildPythonPackage rec {
   pname = "ring-doorbell";
-  version = "0.9.3";
+  version = "0.9.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -30,12 +31,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "ring_doorbell";
     inherit version;
-    hash = "sha256-jzhboyDq3PXkwKKrAehX1F1UEUo9qofb+Z4/W5vwjiU=";
+    hash = "sha256-NnKcUr0SExXRDkNCIGU3LtwU1LIMAZzurn2Aoua1lzA=";
   };
 
   pythonRelaxDeps = [ "requests-oauthlib" ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiofiles
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     oauthlib
     pytz
     typing-extensions
+    websockets
   ];
 
   optional-dependencies = {
