From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-sqlalchemy: fix building
Date: Tue, 08 Apr 2025 15:49:53 +0000
Message-ID: <397153.patch.68986e733be9@nixpkgs.nixlore.dev>
In-Reply-To: <397153@nixpkgs.nixlore.dev>
References: <397153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397153/commits/68986e733be9c9e9d7d9ed2335f39cebbbda2a7d
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-sqlalchemy/default.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
index 5d08a3531586..d121c4db51e8 100644
--- a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  six,
   snowflake-connector-python,
   sqlalchemy,
 }:
@@ -11,6 +12,7 @@ buildPythonPackage rec {
   pname = "snowflake-sqlalchemy";
   version = "1.7.3";
   pyproject = true;
+  build-system = [ hatchling ];
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
@@ -19,9 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-E3UnlsGaQPlxHSgBVGrG8pGCA8fE7yN5x9eidbMQ10w=";
   };
 
-  build-system = [ hatchling ];
-
   dependencies = [
+    six
     snowflake-connector-python
     sqlalchemy
   ];
