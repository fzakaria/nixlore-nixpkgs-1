From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Use `pyproject = true;` instead of format
Date: Wed, 21 May 2025 15:26:13 +0000
Message-ID: <409458.patch.af2917a02beb@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/af2917a02beba9e94ceac0e1c587a2a326213a9d
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
index 7a5959b45902..4f58e49efab7 100644
--- a/pkgs/by-name/wo/wordfence-cli/package.nix
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -13,6 +13,7 @@ let
   self = python3Packages.buildPythonApplication rec {
     pname = "wordfence-cli";
     version = "5.0.1";
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "wordfence";
@@ -45,7 +46,6 @@ let
         --replace '@HS_OUT@'  "${hyperscan.out}"
     '';
 
-    format = "pyproject";
     doCheck = false;
 
     passthru.tests = {
