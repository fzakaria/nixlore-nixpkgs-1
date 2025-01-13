From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlalchemy-json: refactor
Date: Mon, 13 Jan 2025 04:50:25 +0000
Message-ID: <373361.patch.303a115d49bd@nixpkgs.nixlore.dev>
In-Reply-To: <373361@nixpkgs.nixlore.dev>
References: <373361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373361/commits/303a115d49bdce287885deaedae8abd186bd4936
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-json/default.nix               | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-json/default.nix b/pkgs/development/python-modules/sqlalchemy-json/default.nix
index 95719fac909d..2b35f62a26ca 100644
--- a/pkgs/development/python-modules/sqlalchemy-json/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-json/default.nix
@@ -3,18 +3,14 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
   sqlalchemy,
 }:
 
-let
-  version = "0.7.0";
-in
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "sqlalchemy-json";
-  inherit version;
-
-  disabled = pythonOlder "3.6";
+  version = "0.7.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "edelooff";
@@ -23,15 +19,19 @@ buildPythonPackage {
     hash = "sha256-Is3DznojvpWYFSDutzCxRLceQMIiS3ZIg0c//MIOF+s=";
   };
 
-  propagatedBuildInputs = [ sqlalchemy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ sqlalchemy ];
+
+  pythonImportsCheck = [ "sqlalchemy_json" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Full-featured JSON type with mutation tracking for SQLAlchemy";
     homepage = "https://github.com/edelooff/sqlalchemy-json";
     changelog = "https://github.com/edelooff/sqlalchemy-json/tree/v${version}#changelog";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ augustebaum ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ augustebaum ];
   };
 }
