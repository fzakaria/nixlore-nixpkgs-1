From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pykakasi: refactor
Date: Sun, 23 Mar 2025 09:39:17 +0000
Message-ID: <392311.patch.059e42db674f@nixpkgs.nixlore.dev>
In-Reply-To: <392311@nixpkgs.nixlore.dev>
References: <392311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392311/commits/059e42db674f4dedb048121ca3f8d165e4adf300
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykakasi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index c2555281a6b0..55af4374ad8a 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -41,14 +41,12 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # We don't care about benchmarks
-    "test_benchmark"
-    "pytest_benchmark_update_machine_info"
-    "pytest_benchmark_update_json"
     # Assertion error
     "test_aozora"
   ];
 
+  pytestFlagsArray = [ "--benchmark-disable" ];
+
   pythonImportsCheck = [ "pykakasi" ];
 
   meta = with lib; {
