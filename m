From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.dbt-bigquery: update dependencies
Date: Fri, 13 Dec 2024 04:22:15 +0000
Message-ID: <364793.patch.8119a9b9dcb0@nixpkgs.nixlore.dev>
In-Reply-To: <364793@nixpkgs.nixlore.dev>
References: <364793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364793/commits/8119a9b9dcb0abd5e28984985d0d23acf42ba110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-bigquery/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index 3bdf8cfbac7a..bcae9b616be7 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -2,6 +2,8 @@
   lib,
   agate,
   buildPythonPackage,
+  dbt-adapters,
+  dbt-common,
   dbt-core,
   fetchFromGitHub,
   google-cloud-bigquery,
@@ -17,7 +19,7 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
@@ -34,6 +36,8 @@ buildPythonPackage rec {
 
   dependencies = [
     agate
+    dbt-common
+    dbt-adapters
     dbt-core
     google-cloud-bigquery
     google-cloud-storage
