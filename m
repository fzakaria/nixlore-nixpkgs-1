From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] python311Packages.karton-autoit-ripper: modernize
Date: Mon, 12 Aug 2024 00:50:01 +0000
Message-ID: <334019.patch.485e36875125@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/485e36875125f0cfa6f10ce5f1938fc1be86de67
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karton-autoit-ripper/default.nix          | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/karton-autoit-ripper/default.nix b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
index 7974ad57c49e..b71bd366ad41 100644
--- a/pkgs/development/python-modules/karton-autoit-ripper/default.nix
+++ b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
@@ -3,6 +3,7 @@
   autoit-ripper,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   karton-core,
   malduck,
   pythonOlder,
@@ -12,31 +13,32 @@
 buildPythonPackage rec {
   pname = "karton-autoit-ripper";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
-    repo = pname;
+    repo = "karton-autoit-ripper";
     rev = "refs/tags/v${version}";
     hash = "sha256-D+M3JsIN8LUWg8GVweEzySHI7KaBb6cNHHn4pXoq55M=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "autoit-ripper"
+    "malduck"
+    "regex"
+  ];
+
+  dependencies = [
     autoit-ripper
     karton-core
     malduck
     regex
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "autoit-ripper==" "autoit-ripper>=" \
-      --replace "malduck==" "malduck>=" \
-      --replace "regex==" "regex>="
-  '';
-
   # Module has no tests
   doCheck = false;
 
