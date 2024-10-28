From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.exchangelib: 5.4.3 -> 5.5.0
Date: Mon, 28 Oct 2024 23:40:41 +0000
Message-ID: <351993.patch.0ae1cd185b7e@nixpkgs.nixlore.dev>
In-Reply-To: <351993@nixpkgs.nixlore.dev>
References: <351993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351993/commits/0ae1cd185b7e98a8a7c1803ab45769db0651043d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exchangelib/default.nix          | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
index 0f6e58d0cb2c..b1898d0e917f 100644
--- a/pkgs/development/python-modules/exchangelib/default.nix
+++ b/pkgs/development/python-modules/exchangelib/default.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  backports-zoneinfo,
   buildPythonPackage,
   cached-property,
   defusedxml,
   dnspython,
   fetchFromGitHub,
-  flake8,
   isodate,
   lxml,
   oauthlib,
@@ -20,7 +18,6 @@
   requests-ntlm,
   requests-gssapi,
   requests-oauthlib,
-  requests-kerberos,
   requests-mock,
   setuptools,
   tzdata,
@@ -29,16 +26,16 @@
 
 buildPythonPackage rec {
   pname = "exchangelib";
-  version = "5.4.3";
+  version = "5.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "ecederstrand";
     repo = "exchangelib";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SX5F0OXKdxA2HoDwvCe4M7RftdjUEdQuFbxRyuABC4E=";
+    hash = "sha256-nu1uhsUc4NhVE08RtaD8h6KL6DFzA8mPcCJ/cX2UYME=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
@@ -56,10 +53,9 @@ buildPythonPackage rec {
     requests
     requests-ntlm
     requests-oauthlib
-    requests-kerberos
     tzdata
     tzlocal
-  ] ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
+  ];
 
   optional-dependencies = {
     complete = [
@@ -73,7 +69,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    flake8
     psutil
     python-dateutil
     pytz
