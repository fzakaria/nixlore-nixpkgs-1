From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.dbt-postgres: update Python version, remove env variable
Date: Sun, 15 Dec 2024 22:47:37 +0000
Message-ID: <365456.patch.752b7f8b3191@nixpkgs.nixlore.dev>
In-Reply-To: <365456@nixpkgs.nixlore.dev>
References: <365456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365456/commits/752b7f8b3191decbdac76fa934721dd99602428f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-postgres/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index 88503cdd5c2b..2db1292cb24c 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
@@ -25,8 +25,6 @@ buildPythonPackage rec {
     hash = "sha256-lywWf78rluX17D5bcfehHd7X18tAdw3HZ65v440jETc=";
   };
 
-  env.DBT_PSYCOPG2_NAME = "psycopg2";
-
   build-system = [ hatchling ];
 
   pythonRemoveDeps = [ "psycopg2-binary" ];
