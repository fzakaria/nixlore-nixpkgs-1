From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.coredis: refactor
Date: Thu, 08 May 2025 17:20:42 +0000
Message-ID: <405304.patch.381624849761@nixpkgs.nixlore.dev>
In-Reply-To: <405304@nixpkgs.nixlore.dev>
References: <405304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405304/commits/381624849761a493851d28cbd72f208c82be5efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 5753cb7327d8..5f4f4c6c24ae 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -11,7 +11,6 @@
   pytest-asyncio,
   pytest-lazy-fixtures,
   pytestCheckHook,
-  pythonOlder,
   redis,
   typing-extensions,
   wrapt,
@@ -22,11 +21,9 @@ buildPythonPackage rec {
   version = "4.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "alisaifee";
-    repo = pname;
+    repo = "coredis";
     tag = version;
     hash = "sha256-EMiZkKUcVbinWtYimNSQ715PH7pCrXpNKqseLFCu/48=";
   };
@@ -37,7 +34,7 @@ buildPythonPackage rec {
     sed -i '/pympler/d' pyproject.toml
     sed -i '/types_deprecated/d' pyproject.toml
     substituteInPlace pytest.ini \
-      --replace "-K" ""
+      --replace-fail "-K" ""
   '';
 
   build-system = [
@@ -71,11 +68,11 @@ buildPythonPackage rec {
     "tests/test_utils.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Async redis client with support for redis server, cluster & sentinel";
     homepage = "https://github.com/alisaifee/coredis";
     changelog = "https://github.com/alisaifee/coredis/blob/${src.tag}/HISTORY.rst";
-    license = licenses.mit;
-    teams = [ teams.wdz ];
+    license = lib.licenses.mit;
+    teams = [ lib.teams.wdz ];
   };
 }
