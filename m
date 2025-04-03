From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python312Packages.shippinglabel: fix hatch to be in build-system
Date: Thu, 03 Apr 2025 21:35:45 +0000
Message-ID: <395862.patch.b85bec4e00b0@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/b85bec4e00b0c6d14bd6584e95959405179798c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shippinglabel/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/shippinglabel/default.nix b/pkgs/development/python-modules/shippinglabel/default.nix
index fa4633ad5371..a6f732e19775 100644
--- a/pkgs/development/python-modules/shippinglabel/default.nix
+++ b/pkgs/development/python-modules/shippinglabel/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  setuptools,
   dist-meta,
   dom-toml,
   domdf-python-tools,
@@ -21,7 +20,10 @@ buildPythonPackage rec {
     hash = "sha256-uvQ6MjHp1X63PlEDQKaiYMLoB7/gqs4KfFyZoCeNNXQ=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
 
   dependencies = [
     dist-meta
@@ -29,8 +31,6 @@ buildPythonPackage rec {
     domdf-python-tools
     packaging
     typing-extensions
-    hatchling
-    hatch-requirements-txt
   ];
 
   meta = {
