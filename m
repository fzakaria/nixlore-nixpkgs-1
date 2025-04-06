From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.decora-wifi: refactor
Date: Sun, 06 Apr 2025 12:40:44 +0000
Message-ID: <396547.patch.5cca3ad45fa6@nixpkgs.nixlore.dev>
In-Reply-To: <396547@nixpkgs.nixlore.dev>
References: <396547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396547/commits/5cca3ad45fa6ce6f890bfc72ce15bdb9765ea28e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update pname
- add changelog to meta
---
 pkgs/development/python-modules/decora-wifi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
index d4c3f3a8fccf..6227e2f7c165 100644
--- a/pkgs/development/python-modules/decora-wifi/default.nix
+++ b/pkgs/development/python-modules/decora-wifi/default.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "decora_wifi";
+  pname = "decora-wifi";
   version = "1.5";
   pyproject = true;
 
@@ -19,14 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-oWETtzZueNJC0lTWdLfk3SOuvnqrJ9wp5rOSPJxH3M4=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     requests
     inflect
   ];
+
   pythonImportsCheck = [ "decora_wifi" ];
 
   # No tests in Pypi source
@@ -35,6 +34,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for controlling Leviton Decora Smart Wi-Fi devices";
     homepage = "https://github.com/tlyakhov/python-decora_wifi";
+    changelog = "https://github.com/tlyakhov/python-decora_wifi/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Continous ];
   };
