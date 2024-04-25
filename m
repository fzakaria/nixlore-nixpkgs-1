From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python312Packages.avro: disable
Date: Thu, 25 Apr 2024 02:52:10 +0000
Message-ID: <306687.patch.07ccd64d82c6@nixpkgs.nixlore.dev>
In-Reply-To: <306687@nixpkgs.nixlore.dev>
References: <306687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306687/commits/07ccd64d82c63b35c08d092026fc5b43e97a0d26
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/avro/default.nix b/pkgs/development/python-modules/avro/default.nix
index b023936e4314..3a274136a3c6 100644
--- a/pkgs/development/python-modules/avro/default.nix
+++ b/pkgs/development/python-modules/avro/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , pythonOlder
+, pythonAtLeast
 , fetchPypi
 , typing-extensions
 , pytestCheckHook
@@ -11,7 +12,8 @@ buildPythonPackage rec {
   version = "1.11.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  # distutils usage: https://github.com/search?q=repo%3Aapache%2Favro%20distutils&type=code
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
