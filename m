From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ansible: tidy-up using `pythonRelaxBuildDepsHook`
Date: Fri, 14 Feb 2025 19:39:23 +0000
Message-ID: <382125.patch.3be5373d2451@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125/commits/3be5373d24512f2e9afadbfd75d476259e1c2ec0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 090b58a2411d..69707719c031 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -48,15 +48,6 @@ buildPythonPackage rec {
       --replace "[python," "["
 
     patchShebangs --build packaging/cli-doc/build.py
-
-    SETUPTOOLS_PATTERN='"setuptools[0-9 <>=.,]+"'
-    PYPROJECT=$(cat pyproject.toml)
-    if [[ "$PYPROJECT" =~ $SETUPTOOLS_PATTERN ]]; then
-      echo "setuptools replace: ''${BASH_REMATCH[0]}"
-      echo "''${PYPROJECT//''${BASH_REMATCH[0]}/'"setuptools"'}" > pyproject.toml
-    else
-      exit 2
-    fi
   '';
 
   nativeBuildInputs = [
@@ -89,6 +80,8 @@ buildPythonPackage rec {
     xmltodict
   ] ++ lib.optionals windowsSupport [ pywinrm ];
 
+  __structuredAttrs = true;  # required for pyRelaxBuildDeps
+  pythonRelaxBuildDeps = [ "setuptools" ];
   pythonRelaxDeps = [ "resolvelib" ];
 
   postInstall = ''
