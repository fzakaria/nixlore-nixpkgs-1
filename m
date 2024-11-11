From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymee: fix build by using re
Date: Mon, 11 Nov 2024 03:13:46 +0000
Message-ID: <355117.patch.735045345824@nixpkgs.nixlore.dev>
In-Reply-To: <355117@nixpkgs.nixlore.dev>
References: <355117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355117/commits/735045345824a4111c116a481ff2b9148eff3a38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymee/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pymee/default.nix b/pkgs/development/python-modules/pymee/default.nix
index 18be89f33a66..4c77f1e14221 100644
--- a/pkgs/development/python-modules/pymee/default.nix
+++ b/pkgs/development/python-modules/pymee/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   aiohttp,
   websockets,
+  regex,
 }:
 
 buildPythonPackage rec {
@@ -23,6 +24,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     websockets
+    regex
   ];
 
   pythonImportsCheck = [ "pymee" ];
