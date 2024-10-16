From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubi_reader: 0.8.5 -> 0.8.9
Date: Wed, 16 Oct 2024 12:54:36 +0000
Message-ID: <349029.patch.590c14557021@nixpkgs.nixlore.dev>
In-Reply-To: <349029@nixpkgs.nixlore.dev>
References: <349029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349029/commits/590c1455702111c31eea19df3f5e7900df47102e
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubi_reader/package.nix | 33 ++++++++++++++------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ub/ubi_reader/package.nix b/pkgs/by-name/ub/ubi_reader/package.nix
index 0d2e059b78f0..20c3782e9062 100644
--- a/pkgs/by-name/ub/ubi_reader/package.nix
+++ b/pkgs/by-name/ub/ubi_reader/package.nix
@@ -1,29 +1,32 @@
-{ lib
-, python3
-, fetchFromGitHub
+{
+  fetchFromGitHub,
+  lib,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ubi_reader";
-  version = "0.8.5";
-  format = "setuptools";
+  version = "0.8.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jrspruitt";
-    repo = pname;
-    rev = "v${version}-master";
-    hash = "sha256-tjQs1F9kcFrC9FDkfdnax0C8O8Bg7blkpL7GU56eeWU=";
+    owner = "onekey-sec";
+    repo = "ubi_reader";
+    rev = "v${version}";
+    hash = "sha256-04HwzkonPzzWfX8VE//fMoVv5ggAS+61zx2W8VEUIy4=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [ python-lzo ];
+  build-system = [ python3.pkgs.poetry-core ];
+
+  dependencies = [ python3.pkgs.lzallright ];
 
   # There are no tests in the source
   doCheck = false;
 
-  meta = with lib; {
-    description = "Collection of Python scripts for reading information about and extracting data from UBI and UBIFS images";
-    homepage = "https://github.com/jrspruitt/ubi_reader";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ vlaci ];
+  meta = {
+    description = "Python scripts capable of extracting and analyzing the contents of UBI and UBIFS images";
+    homepage = "https://github.com/onekey-sec/ubi_reader";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ vlaci ];
   };
 }
