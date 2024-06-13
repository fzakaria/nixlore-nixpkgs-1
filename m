From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.altgraph: add missing dependency
Date: Thu, 13 Jun 2024 16:13:34 +0000
Message-ID: <319604.patch.90d89c4c639e@nixpkgs.nixlore.dev>
In-Reply-To: <319604@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604/commits/90d89c4c639e5ba87a924080c240f6dc0a2a654b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altgraph/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
index e45be70d4a08..7a9ab0a71cf8 100644
--- a/pkgs/development/python-modules/altgraph/default.nix
+++ b/pkgs/development/python-modules/altgraph/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools
 }:
 
 buildPythonPackage rec {
@@ -15,6 +16,12 @@ buildPythonPackage rec {
     sha256 = "sha256-G1r7uY9sTcrbLirmq5+plLu4wddfT6ltNA+UN65FRAY=";
   };
 
+  dependencies = [
+    # setuptools in dependencies is intentional
+    # https://github.com/ronaldoussoren/altgraph/issues/21
+    setuptools
+  ];
+
   pythonImportsCheck = [ "altgraph" ];
 
   meta = with lib; {
