From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.w1thermsensor: disable on unsupported Python releases
Date: Mon, 16 Oct 2023 15:33:47 +0000
Message-ID: <261431.patch.9e7b0190b6e9@nixpkgs.nixlore.dev>
In-Reply-To: <261431@nixpkgs.nixlore.dev>
References: <261431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261431/commits/9e7b0190b6e903560501fd62f308a27f6fc5d987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/w1thermsensor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
index e1f5044021ce..a60c545a2536 100644
--- a/pkgs/development/python-modules/w1thermsensor/default.nix
+++ b/pkgs/development/python-modules/w1thermsensor/default.nix
@@ -17,7 +17,9 @@
 buildPythonPackage rec {
   pname = "w1thermsensor";
   version = "2.3.0";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -48,7 +50,7 @@ buildPythonPackage rec {
     tomli
   ];
 
-  # Tests for 2.0.0 currently fail on python3.11
+  # Tests for 2.0.0 currently fail on Python 3.11
   # https://github.com/timofurrer/w1thermsensor/issues/116
   doCheck = pythonOlder "3.11";
 
