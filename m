From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python311Packages.mechanize: add format
Date: Fri, 10 Nov 2023 07:37:45 +0000
Message-ID: <266614.patch.05d8f0746fec@nixpkgs.nixlore.dev>
In-Reply-To: <266614@nixpkgs.nixlore.dev>
References: <266614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266614/commits/05d8f0746fecab486b3c0fa127c1ae58f78054f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/mechanize/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mechanize/default.nix b/pkgs/development/python-modules/mechanize/default.nix
index 390f2955493b..b02de661fc78 100644
--- a/pkgs/development/python-modules/mechanize/default.nix
+++ b/pkgs/development/python-modules/mechanize/default.nix
@@ -2,18 +2,24 @@
 , buildPythonPackage
 , fetchPypi
 , html5lib
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "mechanize";
   version = "0.4.9";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-aaXtsJYvkh6LEINzaMIkLYrQSfC5H/aZzn9gG/xDFSE=";
   };
 
-  propagatedBuildInputs = [ html5lib ];
+  propagatedBuildInputs = [
+    html5lib
+  ];
 
   doCheck = false;
 
