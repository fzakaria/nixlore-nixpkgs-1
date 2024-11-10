From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phonemizer: fix build
Date: Sun, 10 Nov 2024 08:48:21 +0000
Message-ID: <354946.patch.42be8c49fb89@nixpkgs.nixlore.dev>
In-Reply-To: <354946@nixpkgs.nixlore.dev>
References: <354946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354946/commits/42be8c49fb89a1d9c7dc1cdf03cf0d3894e95c6f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/phonemizer/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
index 7a0deabae3c0..b0c6a674bee1 100644
--- a/pkgs/development/python-modules/phonemizer/default.nix
+++ b/pkgs/development/python-modules/phonemizer/default.nix
@@ -10,22 +10,22 @@
   dlinfo,
   typing-extensions,
   espeak-ng,
+  setuptools,
+  pytest,
 }:
 
 buildPythonPackage rec {
   pname = "phonemizer";
   version = "3.3.0";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Xgw4Ei7/4LMxok5nSv8laHTs4WnXCpzxEgM3tW+OPQw=";
   };
 
-  postPatch = ''
-    sed -i '/pytest-runner/d' setup.py
-  '';
-
   patches = [
     (substituteAll {
       src = ./backend-paths.patch;
@@ -46,12 +46,12 @@ buildPythonPackage rec {
   # so let's disable related tests.
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/bootphon/phonemizer";
     changelog = "https://github.com/bootphon/phonemizer/blob/v${version}/CHANGELOG.md";
     description = "Simple text to phones converter for multiple languages";
     mainProgram = "phonemize";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
