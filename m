From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.namex: 0.0.8 -> 0.0.9
Date: Wed, 30 Apr 2025 16:50:19 +0000
Message-ID: <403105.patch.1b1047da21c1@nixpkgs.nixlore.dev>
In-Reply-To: <403105@nixpkgs.nixlore.dev>
References: <403105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403105/commits/1b1047da21c1d7f76b5a5f9cc871396c7f1ded73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/namex/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
index 4e7fadf84796..13b161d2e267 100644
--- a/pkgs/development/python-modules/namex/default.nix
+++ b/pkgs/development/python-modules/namex/default.nix
@@ -3,28 +3,26 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "namex";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
-  # Not using fetchFromGitHub because the repo does not have any tag/release.
+  # Not using fetchFromGitHub because the repo does not have any tag/release
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MqUPbFZcC7EKp2KYyVlQer3A6FDv4IXcOPNED8s6qQs=";
+    hash = "sha256-it/qnaXOpb6PTmMjSbRmnjAXLHhZ4f2XRZ/fOxdGklM=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   pythonImportsCheck = [ "namex" ];
 
-  # This packages has no tests.
+  # No tests
   doCheck = false;
 
   meta = {
