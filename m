From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wagtail: 6.2.2 -> 6.3.1
Date: Thu, 28 Nov 2024 10:22:23 +0000
Message-ID: <359811.patch.a2bbfcd3f5a5@nixpkgs.nixlore.dev>
In-Reply-To: <359811@nixpkgs.nixlore.dev>
References: <359811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359811/commits/a2bbfcd3f5a53033612e46d7abb1e25dd6ffd9a2
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail/default.nix         |  4 ++--
 .../python-modules/wagtail/tests.nix           | 18 ++++++++++--------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 6c4fed94b591..172dfea908f7 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "6.2.2";
+  version = "6.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UGrCtZ2uhQaa51S0W8E7kcvYbpLU9dZjZYdzsO16Frk=";
+    hash = "sha256-k4dsx6O/z/9MA5OUlWLL8knyRMTKZT1Yoturc39FVxU=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/wagtail/tests.nix b/pkgs/development/python-modules/wagtail/tests.nix
index de45570c41ca..dc65d54a0d4f 100644
--- a/pkgs/development/python-modules/wagtail/tests.nix
+++ b/pkgs/development/python-modules/wagtail/tests.nix
@@ -7,6 +7,7 @@
   elasticsearch,
   freezegun,
   jinja2,
+  msrest,
   python-dateutil,
   python,
   pytz,
@@ -23,17 +24,18 @@ buildPythonPackage {
   dontInstall = true;
 
   checkInputs = [
-    wagtail
-    wagtail-factories
-    jinja2
-    freezegun
-    elasticsearch
     azure-mgmt-cdn
-    python-dateutil
-    pytz
+    azure-mgmt-frontdoor
     boto3
     django-pattern-library
-    azure-mgmt-frontdoor
+    elasticsearch
+    freezegun
+    jinja2
+    msrest
+    python-dateutil
+    pytz
+    wagtail
+    wagtail-factories
   ];
 
   checkPhase = ''
