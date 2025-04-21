From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.cx-freeze: unbreak
Date: Mon, 21 Apr 2025 06:42:35 +0000
Message-ID: <400473.patch.3ba6ce02f269@nixpkgs.nixlore.dev>
In-Reply-To: <400473@nixpkgs.nixlore.dev>
References: <400473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400473/commits/3ba6ce02f269a51e8b8a83ab27a5d37d581826ad
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cx-freeze/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index dd07a6f71cba..0a0e530e58a8 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -33,7 +33,8 @@ buildPythonPackage rec {
     sed -i /patchelf/d pyproject.toml
     # Build system requirements
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=70.1,<76" "setuptools"
+      --replace-fail "setuptools>=70.1,<=78.1.0" "setuptools" \
+      --replace-fail "setuptools>=65.6.3,<=78.1.0" "setuptools"
   '';
 
   build-system = [
@@ -47,6 +48,7 @@ buildPythonPackage rec {
       distutils
       packaging
       setuptools
+      filelock
     ]
     ++ lib.optionals (pythonOlder "3.11") [
       tomli
@@ -55,7 +57,6 @@ buildPythonPackage rec {
       importlib-metadata
       typing-extensions
     ]
-    ++ lib.optional stdenv.hostPlatform.isLinux filelock
     ++ lib.optional stdenv.hostPlatform.isDarwin dmgbuild;
 
   makeWrapperArgs = [
