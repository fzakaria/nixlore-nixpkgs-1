From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] python311Packages.block-io: modernize
Date: Mon, 12 Aug 2024 02:01:46 +0000
Message-ID: <334030.patch.8d409110a5cb@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/8d409110a5cb76a77e66ab62e79b7c52aa2e3b21
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/block-io/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
index 65190dcca668..d3a7b7213d6b 100644
--- a/pkgs/development/python-modules/block-io/default.nix
+++ b/pkgs/development/python-modules/block-io/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "block-io";
   version = "2.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -22,7 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-M7czfpagXqoWWSu4enB3Z2hc2GtAaskI6cnJzJdpC8I=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "base58" ];
+
+  dependencies = [
     base58
     bitcoin-utils-fork-minimal
     pycryptodome
@@ -30,11 +34,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  preConfigure = ''
-    substituteInPlace setup.py \
-      --replace "base58==2.1.0" "base58>=2.1.0"
-  '';
-
   # Tests needs a BlockIO API key to run properly
   # https://github.com/BlockIo/block_io-python/blob/79006bc8974544b70a2d8e9f19c759941d32648e/test.py#L18
   doCheck = false;
