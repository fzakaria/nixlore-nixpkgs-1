From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.graspologic: relax beartype and hyppo
Date: Fri, 01 Nov 2024 23:00:41 +0000
Message-ID: <353016.patch.c0ebcd4ee6cc@nixpkgs.nixlore.dev>
In-Reply-To: <353016@nixpkgs.nixlore.dev>
References: <353016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353016/commits/c0ebcd4ee6cc0ec3c2e8bdc450ed0c871bdf505a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/graspologic/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
index c6a72fc6ee34..7833df472eb7 100644
--- a/pkgs/development/python-modules/graspologic/default.nix
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -42,7 +42,11 @@ buildPythonPackage rec {
     poetry-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [ "scipy" ];
+  pythonRelaxDeps = [
+    "beartype"
+    "hyppo"
+    "scipy"
+  ];
 
   dependencies = [
     anytree
@@ -83,8 +87,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://graspologic-org.github.io/graspologic";
     description = "Package for graph statistical algorithms";
+    homepage = "https://graspologic-org.github.io/graspologic";
+    changelog = "https://github.com/graspologic-org/graspologic/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ bcdarwin ];
   };
