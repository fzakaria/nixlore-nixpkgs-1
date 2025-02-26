From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-session: cleanup & fix on darwin
Date: Wed, 26 Feb 2025 12:23:04 +0000
Message-ID: <385237.patch.da297a598802@nixpkgs.nixlore.dev>
In-Reply-To: <385237@nixpkgs.nixlore.dev>
References: <385237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385237/commits/da297a598802a9e1b1ed716127685a6d472fdcf9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-session/default.nix  | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index d4b5857eefeb..3439deca8c65 100644
--- a/pkgs/development/python-modules/flask-session/default.nix
+++ b/pkgs/development/python-modules/flask-session/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
 
@@ -11,7 +12,7 @@
   cachelib,
   msgspec,
 
-  # checks
+  # tests
   boto3,
   flask-sqlalchemy,
   pytestCheckHook,
@@ -53,8 +54,8 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    ${pkgs.redis}/bin/redis-server &
-    ${pkgs.memcached}/bin/memcached &
+    ${lib.getExe' pkgs.redis "redis-server"} &
+    ${lib.getExe pkgs.memcached} &
   '';
 
   postCheck = ''
@@ -62,17 +63,25 @@ buildPythonPackage rec {
     kill %%
   '';
 
-  disabledTests = [ "test_mongo_default" ]; # unfree
+  disabledTests = [
+    # unfree
+    "test_mongo_default"
+  ];
 
   disabledTestPaths = [ "tests/test_dynamodb.py" ];
 
   pythonImportsCheck = [ "flask_session" ];
 
-  meta = with lib; {
+  __darwinAllowLocalNetworking = true;
+
+  # Hang indefinitely
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+
+  meta = {
     description = "Flask extension that adds support for server-side sessions";
     homepage = "https://github.com/pallets-eco/flask-session";
     changelog = "https://github.com/pallets-eco/flask-session/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ zhaofengli ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ zhaofengli ];
   };
 }
