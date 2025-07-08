From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pebble: re-enable darwin tests
Date: Tue, 08 Jul 2025 19:18:34 +0000
Message-ID: <423574.patch.09be507f0f2e@nixpkgs.nixlore.dev>
In-Reply-To: <423574@nixpkgs.nixlore.dev>
References: <423574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423574/commits/09be507f0f2ea5102e95374719b95a0b1ea1dfdd
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pebble/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pebble/default.nix b/pkgs/development/python-modules/pebble/default.nix
index 471e88b912f4..61de90dbb032 100644
--- a/pkgs/development/python-modules/pebble/default.nix
+++ b/pkgs/development/python-modules/pebble/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -28,7 +27,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  disabledTests = [
+    # Timing-sensitive
+    "test_process_pool_map_timeout_chunks"
+  ];
 
   pythonImportsCheck = [ "pebble" ];
 
