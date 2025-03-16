From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.litellm: 1.59.8 -> 1.63.11
Date: Sun, 16 Mar 2025 09:36:20 +0000
Message-ID: <390335.patch.0dec5c9f74ae@nixpkgs.nixlore.dev>
In-Reply-To: <390335@nixpkgs.nixlore.dev>
References: <390335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390335/commits/0dec5c9f74ae3869cc47141d88860408363ccbda
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 46f3538a6912..e69090bbca02 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.59.8";
+  version = "1.63.11";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -47,14 +47,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
-    tag = "v${version}";
-    hash = "sha256-2OkREmgs+r+vco1oEVgp5nq7cfwIAlMAh0FL2ceO88Y=";
+    tag = "v${version}-stable";
+    hash = "sha256-j2RfuVffmWoeAAVcT579S9pU06haKEYYa7FcpMzu9uA=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "httpx" ];
-
   dependencies = [
     aiohttp
     click
