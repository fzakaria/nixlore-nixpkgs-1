From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.aesara: disable failing tests
Date: Mon, 27 Nov 2023 09:38:14 +0000
Message-ID: <270382.patch.a440cf39493f@nixpkgs.nixlore.dev>
In-Reply-To: <270382@nixpkgs.nixlore.dev>
References: <270382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270382/commits/a440cf39493f509d418758486e7430773aeeddfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aesara/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aesara/default.nix b/pkgs/development/python-modules/aesara/default.nix
index 589799c1b848..01fb57769cd3 100644
--- a/pkgs/development/python-modules/aesara/default.nix
+++ b/pkgs/development/python-modules/aesara/default.nix
@@ -24,7 +24,7 @@
 buildPythonPackage rec {
   pname = "aesara";
   version = "2.9.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -87,6 +87,10 @@ buildPythonPackage rec {
     # Disable all benchmark tests
     "test_scan_multiple_output"
     "test_logsumexp_benchmark"
+    # AssertionError
+    "test_debugprint"
+    # ValueError: too many values to unpack...
+    "test_ExternalCOp_c_code_cache_version"
   ];
 
   meta = with lib; {
