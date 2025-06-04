From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.google-i18n-address: cleanup, add sarahec as maintainer
Date: Wed, 04 Jun 2025 20:08:02 +0000
Message-ID: <414038.patch.98605ccac0ad@nixpkgs.nixlore.dev>
In-Reply-To: <414038@nixpkgs.nixlore.dev>
References: <414038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414038/commits/98605ccac0ad096d4bbf5cc8e9431d4a8645d48d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-i18n-address/default.nix    | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/google-i18n-address/default.nix b/pkgs/development/python-modules/google-i18n-address/default.nix
index f89e044783cb..acc6f1ee0459 100644
--- a/pkgs/development/python-modules/google-i18n-address/default.nix
+++ b/pkgs/development/python-modules/google-i18n-address/default.nix
@@ -5,7 +5,6 @@
   hatchling,
   requests,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "3.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "mirumee";
     repo = "google-i18n-address";
@@ -30,12 +27,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "i18naddress" ];
 
-  meta = with lib; {
+  meta = {
     description = "Google's i18n address data packaged for Python";
     homepage = "https://github.com/mirumee/google-i18n-address";
-    changelog = "https://github.com/mirumee/google-i18n-address/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = [ ];
+    changelog = "https://github.com/mirumee/google-i18n-address/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sarahec ];
     mainProgram = "update-validation-files";
   };
 }
