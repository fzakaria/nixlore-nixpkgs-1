From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oelint-adv: 6.1.0 -> 6.6.6
Date: Tue, 31 Dec 2024 19:38:38 +0000
Message-ID: <369754.patch.8c6f4ad9d6a4@nixpkgs.nixlore.dev>
In-Reply-To: <369754@nixpkgs.nixlore.dev>
References: <369754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369754/commits/8c6f4ad9d6a4e677db67265a8fad87239e4bd8fb
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/oe/oelint-adv/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index 8d9e37bcff9c..4f5984534b43 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "oelint-adv";
-  version = "6.1.0";
+  version = "6.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = version;
-    hash = "sha256-bDttjeHcIK90W7zPrKNAS4B1L9mibaRjQdnUAU2N8as=";
+    hash = "sha256-vScQzj461Pw4m83581FPSgfQIkfeehCSyFioxEgpSDE=";
   };
 
   build-system = with python3Packages; [
@@ -41,7 +41,10 @@ python3Packages.buildPythonApplication rec {
     "TestClassOelintVarsHomepagePing"
   ];
 
-  pythonRelaxDeps = [ "argcomplete" ];
+  pythonRelaxDeps = [
+    "argcomplete"
+    "urllib3"
+  ];
 
   pythonImportsCheck = [ "oelint_adv" ];
 
