From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyiceberg: enable distutils patch on python3.12
Date: Thu, 26 Dec 2024 09:35:19 +0000
Message-ID: <368281.patch.ab2a3661acaf@nixpkgs.nixlore.dev>
In-Reply-To: <368281@nixpkgs.nixlore.dev>
References: <368281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368281/commits/ab2a3661acafa4e135903780967b5a42eb30a0d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 393de2eed3fb..ba91974b3101 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage rec {
     hash = "sha256-L3YlOtzJv9R4TLeJGzfMQ+0nYtQEsqmgNZpW9B6vVAI=";
   };
 
-  patches = lib.optionals (pythonOlder "3.12") [
+  patches = [
     # Build script fails to build the cython extension on python 3.11 (no issues with python 3.12):
     # distutils.errors.DistutilsSetupError: each element of 'ext_modules' option must be an Extension instance or 2-tuple
     # This error vanishes if Cython and setuptools imports are swapped
