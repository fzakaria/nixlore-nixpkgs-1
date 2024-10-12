From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pysnmp: 6.2.5 -> 7.1.5
Date: Sat, 12 Oct 2024 18:15:43 +0000
Message-ID: <348125.patch.5a90b044d77f@nixpkgs.nixlore.dev>
In-Reply-To: <348125@nixpkgs.nixlore.dev>
References: <348125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348125/commits/5a90b044d77f5d1ceab19f9c63b617333173a2a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lextudio/pysnmp/blob/refs/tags/v7.1.5/CHANGES.rst
---
 pkgs/development/python-modules/pysnmp/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmp/default.nix b/pkgs/development/python-modules/pysnmp/default.nix
index 540d1fbff830..6def3b48a1e1 100644
--- a/pkgs/development/python-modules/pysnmp/default.nix
+++ b/pkgs/development/python-modules/pysnmp/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pysnmp";
-  version = "6.2.6";
+  version = "7.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lextudio";
     repo = "pysnmp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+FfXvsfn8XzliaGUKZlzqbozoo6vDxUkgC87JOoVasY=";
+    hash = "sha256-6KrJfYorC0NDIeoYbtaf5NK+v1YaCdckB1Jjm8BKPdQ=";
   };
 
   pythonRemoveDeps = [ "pytest-cov" ];
@@ -54,7 +54,15 @@ buildPythonPackage rec {
     "test_v1_get"
     "test_v1_next"
     "test_v1_set"
+    #  pysnmp.error.PySnmpError: Bad IPv4/UDP transport address demo.pysnmp.com@161: [Errno -3] Temporary failure in name resolution
     "test_v2c_bulk"
+    "test_v2c_get_table_bulk"
+    "test_v2c_get_table_bulk_0_7"
+    "test_v2c_get_table_bulk_0_8"
+    "test_v2c_get_table_bulk_0_31"
+    "test_v2c_get_table_bulk_0_60"
+    "test_v2c_get_table_bulk_0_5_subtree"
+    "test_v2c_get_table_bulk_0_6_subtree"
     # pysnmp.smi.error.MibNotFoundError
     "test_send_v3_trap_notification"
     "test_addAsn1MibSource"
