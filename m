From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.kaggle: refactor
Date: Sun, 28 Jul 2024 05:08:32 +0000
Message-ID: <330580.patch.3ae2dd92a763@nixpkgs.nixlore.dev>
In-Reply-To: <330580@nixpkgs.nixlore.dev>
References: <330580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330580/commits/3ae2dd92a763b0f04faaad58cae59cb040a93289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaggle/default.nix         | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 474ed30dca59..ec647cf649f7 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -1,37 +1,49 @@
 {
-  buildPythonPackage,
   bleach,
+  buildPythonPackage,
   certifi,
+  charset-normalizer,
   fetchPypi,
+  hatchling,
+  idna,
   lib,
   python-dateutil,
   python-slugify,
-  six,
   requests,
+  setuptools,
+  six,
+  text-unidecode,
   tqdm,
   urllib3,
+  webencodings,
 }:
 
 buildPythonPackage rec {
   pname = "kaggle";
   version = "1.6.17";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Q5p96h1QOfMg/WrV7CG2iNz6cNQFy0IJW4H0HtxAG4E=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ hatchling ];
+
+  dependencies = [
     bleach
     certifi
+    charset-normalizer
+    idna
     python-dateutil
     python-slugify
     requests
+    setuptools
     six
+    text-unidecode
     tqdm
     urllib3
-    bleach
+    webencodings
   ];
 
   # Tests try to access the network.
