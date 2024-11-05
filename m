From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.certbot-dns-ovh: ignore DeprecationWarning
Date: Tue, 05 Nov 2024 12:13:39 +0000
Message-ID: <353812.patch.eca7e4cc74c0@nixpkgs.nixlore.dev>
In-Reply-To: <353812@nixpkgs.nixlore.dev>
References: <353812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353812/commits/eca7e4cc74c0021aa91f11a719391011145f158d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot-dns-ovh/default.nix     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-ovh/default.nix b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
index 4858b5827969..6e976eccb8ce 100644
--- a/pkgs/development/python-modules/certbot-dns-ovh/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
@@ -1,22 +1,25 @@
 {
-  buildPythonPackage,
   acme,
+  buildPythonPackage,
   certbot,
   dns-lexicon,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "certbot-dns-ovh";
-  format = "setuptools";
+  pyproject = true;
 
   inherit (certbot) src version;
   disabled = pythonOlder "3.6";
 
   sourceRoot = "${src.name}/certbot-dns-ovh";
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     acme
     certbot
     dns-lexicon
@@ -28,9 +31,8 @@ buildPythonPackage rec {
     "-o cache_dir=$(mktemp -d)"
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
-    "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
-    "-W 'ignore:Package lexicon.providers is deprecated and will be removed in Lexicon 4>=.:DeprecationWarning'"
-    "-W 'ignore:Legacy configuration object has been used to load the ConfigResolver.:DeprecationWarning'"
+    "-W"
+    "ignore::DeprecationWarning"
   ];
 
   meta = certbot.meta // {
