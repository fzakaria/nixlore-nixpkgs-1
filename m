From: "Dominic Shelton" <frogamic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylink-square: python 3.12 fixes
Date: Tue, 09 Jul 2024 06:19:59 +0000
Message-ID: <325757.patch.cb7ccb8be61a@nixpkgs.nixlore.dev>
In-Reply-To: <325757@nixpkgs.nixlore.dev>
References: <325757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325757/commits/cb7ccb8be61a010ee7fa693053a2c13200250271
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylink-square/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
index 2e8121e0932f..c5771f0fa532 100644
--- a/pkgs/development/python-modules/pylink-square/default.nix
+++ b/pkgs/development/python-modules/pylink-square/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     hash = "sha256-rcM7gvUUfXN5pL9uIihzmOCXA7NKjiMt2GaQaGJxD9M=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     psutil
     six
   ];
@@ -40,6 +40,10 @@ buildPythonPackage rec {
     "test_cp15_register_write_success"
     "test_jlink_restarted"
     "test_set_log_file_success"
+    # AttributeError: 'TestLibrary' object has no attribute 'assertEquals'
+    "test_linux_glibc_unavailable"
+    "test_linux_dl_oserror"
+    "test_linux_dl_unavailable"
   ];
 
   meta = with lib; {
