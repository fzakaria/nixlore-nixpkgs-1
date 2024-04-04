From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 3.13.0 -> 3.14.0
Date: Thu, 04 Apr 2024 20:19:49 +0000
Message-ID: <301637.patch.c079bf21d8de@nixpkgs.nixlore.dev>
In-Reply-To: <301637@nixpkgs.nixlore.dev>
References: <301637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301637/commits/c079bf21d8deb2defa4828a11405b34b718aa51f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/3.14.0
---
 pkgs/by-name/pr/prowler/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index ab3e0da7bc9b..54cdf94882e5 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -6,17 +6,19 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prowler";
-  version = "3.13.0";
+  version = "3.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     rev = "refs/tags/${version}";
-    hash = "sha256-19B6b+xR+f7dIu/6eINsxs7UxuV96QdsNncodC8/N3Q=";
+    hash = "sha256-hQVrKhBgucuZQ2CZKG6VJMsHUGkWNch9em2dRCbEA+A=";
   };
 
   pythonRelaxDeps = [
+    "azure-mgmt-compute"
+    "azure-mgmt-network"
     "azure-mgmt-security"
     "azure-storage-blob"
     "boto3"
@@ -24,8 +26,8 @@ python3.pkgs.buildPythonApplication rec {
     "google-api-python-client"
     "jsonschema"
     "pydantic"
-    "slack-sdk"
     "pydantic"
+    "slack-sdk"
   ];
 
   nativeBuildInputs = with python3.pkgs; [
@@ -42,7 +44,9 @@ python3.pkgs.buildPythonApplication rec {
     azure-identity
     azure-mgmt-applicationinsights
     azure-mgmt-authorization
+    azure-mgmt-compute
     azure-mgmt-cosmosdb
+    azure-mgmt-network
     azure-mgmt-rdbms
     azure-mgmt-security
     azure-mgmt-sql
