From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.vulcan-api: switch to pypa builder
Date: Sat, 02 Nov 2024 15:13:44 +0000
Message-ID: <353147.patch.5162b70d6ef9@nixpkgs.nixlore.dev>
In-Reply-To: <353147@nixpkgs.nixlore.dev>
References: <353147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353147/commits/5162b70d6ef9ac3910f572d4bb536bbe3211c11a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vulcan-api/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vulcan-api/default.nix b/pkgs/development/python-modules/vulcan-api/default.nix
index 7b277269f4ea..5d0ec713cffe 100644
--- a/pkgs/development/python-modules/vulcan-api/default.nix
+++ b/pkgs/development/python-modules/vulcan-api/default.nix
@@ -4,13 +4,13 @@
   aiodns,
   aiohttp,
   buildPythonPackage,
+  setuptools,
   faust-cchardet,
   fetchFromGitHub,
   pyopenssl,
   pythonOlder,
   pytz,
   related,
-  requests,
   uonet-request-signer-hebe,
   yarl,
 }:
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "vulcan-api";
   version = "2.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -29,10 +29,11 @@ buildPythonPackage rec {
     hash = "sha256-FEWm5DvnrEIelRnu/IgWU7h1CTvPQcZ3DbFS2swy/wQ=";
   };
 
-  pythonRemoveDeps = [ "faust-cchardet" ];
+  pythonRemoveDeps = [ "related-without-future" ];
 
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aenum
     aiodns
     aiohttp
@@ -40,7 +41,6 @@ buildPythonPackage rec {
     pyopenssl
     pytz
     related
-    requests
     uonet-request-signer-hebe
     yarl
   ];
