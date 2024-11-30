From: "Devin Singh" <drsingh2518@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.okonomiyaki: Fix darwin build by removing failing substitution
Date: Sat, 30 Nov 2024 18:37:43 +0000
Message-ID: <360519.patch.754b266bf045@nixpkgs.nixlore.dev>
In-Reply-To: <360519@nixpkgs.nixlore.dev>
References: <360519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360519/commits/754b266bf045d6912ba1c967d8f4d46558d8bc71
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okonomiyaki/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
index 3c7ed859e6c4..53f996b2c510 100644
--- a/pkgs/development/python-modules/okonomiyaki/default.nix
+++ b/pkgs/development/python-modules/okonomiyaki/default.nix
@@ -68,10 +68,6 @@ buildPythonPackage rec {
     ''
       substituteInPlace okonomiyaki/runtimes/tests/test_runtime.py \
         --replace-fail 'runtime_info = PythonRuntime.from_running_python()' 'raise unittest.SkipTest() #'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace okonomiyaki/platforms/tests/test_pep425.py \
-        --replace-fail 'self.assertEqual(platform_tag, self.tag.platform)' 'raise unittest.SkipTest()'
     '';
 
   pythonImportsCheck = [ "okonomiyaki" ];
