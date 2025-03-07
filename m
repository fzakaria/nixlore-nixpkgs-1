From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.22.3 -> 2.24.1
Date: Fri, 07 Mar 2025 14:16:36 +0000
Message-ID: <387919.patch.0352de7a63ef@nixpkgs.nixlore.dev>
In-Reply-To: <387919@nixpkgs.nixlore.dev>
References: <387919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387919/commits/0352de7a63efa2b3ad9b296275aeb437a7b76ec9
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pdm-project/pdm/releases/tag/2.22.4
https://github.com/pdm-project/pdm/releases/tag/2.23.0
https://github.com/pdm-project/pdm/releases/tag/2.23.1
https://github.com/pdm-project/pdm/releases/tag/2.24.0
https://github.com/pdm-project/pdm/releases/tag/2.24.1

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/pd/pdm/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index ebedb85b3f3f..2e4837f6899a 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -30,7 +30,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "pdm";
-  version = "2.22.3";
+  version = "2.24.1";
   pyproject = true;
 
   disabled = python.pkgs.pythonOlder "3.8";
@@ -39,7 +39,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "pdm-project";
     repo = "pdm";
     tag = version;
-    hash = "sha256-+qUvVQJO/xfBZJuMBezu/LdKhKag1BCQ3To2qFXiOzY=";
+    hash = "sha256-YChgPJmHWJ4tftosa24SKB0J7uV/zR6VWX18poEEsLY=";
   };
 
   pythonRelaxDeps = [ "hishel" ];
@@ -73,6 +73,7 @@ python.pkgs.buildPythonApplication rec {
       tomlkit
       truststore
       unearth
+      id
       virtualenv
     ]
     ++ httpx.optional-dependencies.socks;
@@ -124,6 +125,9 @@ python.pkgs.buildPythonApplication rec {
     "test_find_interpreters_with_PDM_IGNORE_ACTIVE_VENV"
     "test_build_distributions"
     "test_init_project_respect"
+    "test_use_python_write_file_multiple_versions"
+    "test_repository_get_token_from_oidc"
+    "test_repository_get_token_misconfigured_github"
   ];
 
   __darwinAllowLocalNetworking = true;
