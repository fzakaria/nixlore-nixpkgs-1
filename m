From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cattrs: cosmetic changes
Date: Mon, 02 Dec 2024 16:40:07 +0000
Message-ID: <361150.patch.9544e5785107@nixpkgs.nixlore.dev>
In-Reply-To: <361150@nixpkgs.nixlore.dev>
References: <361150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361150/commits/9544e5785107f150cbec68e19d38f4a9743f1ccc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cattrs/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index edf8becd02fb..8772932278e8 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -27,13 +27,11 @@
 buildPythonPackage rec {
   pname = "cattrs";
   version = "24.1.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-attrs";
-    repo = pname;
+    repo = "cattrs";
     rev = "refs/tags/v${version}";
     hash = "sha256-LSP8a/JduK0h9GytfbN7/CjFlnGGChaa3VbbCHQ3AFE=";
   };
@@ -116,11 +114,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cattr" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python custom class converters for attrs";
     homepage = "https://github.com/python-attrs/cattrs";
     changelog = "https://github.com/python-attrs/cattrs/blob/${src.rev}/HISTORY.md";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
