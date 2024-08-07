From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ioc-scan: refactor
Date: Wed, 07 Aug 2024 06:51:36 +0000
Message-ID: <332922.patch.032cabedbb22@nixpkgs.nixlore.dev>
In-Reply-To: <332922@nixpkgs.nixlore.dev>
References: <332922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332922/commits/032cabedbb22d21c444c2234bf6fea3da31d2672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ioc-scan/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/ioc-scan/default.nix b/pkgs/tools/security/ioc-scan/default.nix
index 99cf78a8079a..805aee0230bb 100644
--- a/pkgs/tools/security/ioc-scan/default.nix
+++ b/pkgs/tools/security/ioc-scan/default.nix
@@ -6,7 +6,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "ioc-scan";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cisagov";
@@ -17,21 +17,19 @@ python3.pkgs.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace pytest.ini \
-      --replace " --cov" ""
+      --replace-fail " --cov" ""
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
-    docopt
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
+
+  propagatedBuildInputs = with python3.pkgs; [ docopt];
 
   nativeCheckInputs = with python3.pkgs; [
     pyfakefs
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "ioc_scan"
-  ];
+  pythonImportsCheck = [ "ioc_scan" ];
 
   meta = with lib; {
     description = "Tool to search a filesystem for indicators of compromise (IoC)";
