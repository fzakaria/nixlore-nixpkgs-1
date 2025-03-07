From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.buienradar: 1.0.7 -> 1.0.9
Date: Fri, 07 Mar 2025 19:12:59 +0000
Message-ID: <387991.patch.840d047d531b@nixpkgs.nixlore.dev>
In-Reply-To: <387991@nixpkgs.nixlore.dev>
References: <387991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387991/commits/840d047d531b35c4a4067e4739b47084a822306a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mjj4791/python-buienradar/compare/refs/tags/1.0.7...1.0.9

Changelog: https://github.com/mjj4791/python-buienradar/blob/1.0.9/CHANGLOG.rst
---
 .../python-modules/buienradar/default.nix     | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/buienradar/default.nix b/pkgs/development/python-modules/buienradar/default.nix
index cbaf33dfcd0f..db85a6ed8a35 100644
--- a/pkgs/development/python-modules/buienradar/default.nix
+++ b/pkgs/development/python-modules/buienradar/default.nix
@@ -5,26 +5,29 @@
   docopt,
   pytz,
   requests,
+  requests-mock,
   setuptools,
   vincenty,
   xmltodict,
+  syrupy,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "buienradar";
-  version = "1.0.7";
-  format = "setuptools";
+  version = "1.0.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjj4791";
     repo = "python-buienradar";
-    # https://github.com/mjj4791/python-buienradar/issues/14
     tag = version;
-    hash = "sha256-DwOysdA6B9DMH1j/1Oetx2rCgqwk/UggCdH0lBVS6Hw=";
+    hash = "sha256-DTdxzBe9fBOH5fHME++oq62xMtBKnjY7BCevwjl8VZ8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     docopt
     pytz
     requests
@@ -33,7 +36,13 @@ buildPythonPackage rec {
     xmltodict
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+    syrupy
+  ];
+
+  pytestFlagsArray = [ "--snapshot-update" ];
 
   disabledTests = [
     # require network connection
