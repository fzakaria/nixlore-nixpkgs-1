From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] fixup! python311Packages.pyarrow: relax setuptools_scm constraint
Date: Thu, 14 Dec 2023 23:22:35 +0000
Message-ID: <274322.patch.547e9e301369@nixpkgs.nixlore.dev>
In-Reply-To: <274322@nixpkgs.nixlore.dev>
References: <274322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274322/commits/547e9e301369d9ade7219e37cb636e0db348d9a4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 2ddf651d7fda..fc424376477e 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -36,10 +36,8 @@ buildPythonPackage rec {
   sourceRoot = "apache-arrow-${version}/python";
 
   postPatch = ''
-    for file in "pyproject.toml" "setup.py"; do
-      substituteInPlace $file \
-        --replace "setuptools_scm < 8.0.0" "setuptools_scm"
-    done
+    substituteInPlace pyproject.toml setup.py \
+      --replace "setuptools_scm < 8.0.0" "setuptools_scm"
   '';
 
   nativeBuildInputs = [
