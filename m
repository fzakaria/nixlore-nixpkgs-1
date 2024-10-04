From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.xml2rfc: switch to pypa builder
Date: Fri, 04 Oct 2024 21:52:12 +0000
Message-ID: <346525.patch.cb7699b09b39@nixpkgs.nixlore.dev>
In-Reply-To: <346525@nixpkgs.nixlore.dev>
References: <346525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346525/commits/cb7699b09b392c606eb5fe81a4f7738ed62645da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xml2rfc/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 34dc6116a3f1..84129e8a27d4 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -22,13 +22,14 @@
   pythonOlder,
   pyyaml,
   requests,
+  setuptools,
   wcwidth,
 }:
 
 buildPythonPackage rec {
   pname = "xml2rfc";
   version = "3.23.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -45,7 +46,11 @@ buildPythonPackage rec {
       --replace-fail "test flaketest" "test"
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "lxml" ];
+
+  dependencies = [
     appdirs
     configargparse
     dict2xml
