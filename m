From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.http-ece: modernize
Date: Mon, 29 Jul 2024 04:33:59 +0000
Message-ID: <330771.patch.0c54982fa169@nixpkgs.nixlore.dev>
In-Reply-To: <330771@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771/commits/0c54982fa16962b9687563c81c73c61e6162bbc4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/http-ece/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/http-ece/default.nix b/pkgs/development/python-modules/http-ece/default.nix
index 307a7b1f4d5e..d4010abc5242 100644
--- a/pkgs/development/python-modules/http-ece/default.nix
+++ b/pkgs/development/python-modules/http-ece/default.nix
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "http-ece";
   version = "1.2.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "web-push-libs";
@@ -21,14 +22,16 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/python";
 
-  propagatedBuildInputs = [ cryptography ];
+  build-system = [ setuptools ];
+
+  dependencies = [ cryptography ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Encipher HTTP Messages";
     homepage = "https://github.com/web-push-libs/encrypted-content-encoding";
     license = lib.licenses.mit;
