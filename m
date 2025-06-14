From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mailutils: remove crufty workarounds
Date: Sat, 14 Jun 2025 11:53:03 +0000
Message-ID: <416667.patch.1393077586e6@nixpkgs.nixlore.dev>
In-Reply-To: <416667@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667/commits/1393077586e691bbad84721a4eca6173d3afcd76
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AT_TESTED issue has been fixed upstream: "libmu_scm/tests/testsuite.at: Fix improper use of AT_TESTED." in
https://cgit.git.savannah.gnu.org/cgit/mailutils.git/commit/?id=f5a0204d8663b7a583e551647ffbf95b081d39e3 .

The tty issue has been fixed upstream: "comsat/tests/testsuite.at: Use local file instead of the tty." in
https://cgit.git.savannah.gnu.org/cgit/mailutils.git/commit/?id=016c4a978a69cc8990b5aab6c88cbac6fda57203 .

The LD_LIBRARY_PATH has been added in 2017 and seems to be no longer necessary as the test suite passes without it.
---
 pkgs/tools/networking/mailutils/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index 0cfe05feac0b..efd93e5c824f 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -112,20 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin; # ERROR: All 46 tests were run, 46 failed unexpectedly.
-  doInstallCheck = false; # fails
-
-  preCheck = ''
-    # Disable comsat tests that fail without tty in the sandbox.
-    tty -s || echo > comsat/tests/testsuite.at
-    # Remove broken macro
-    sed -i '/AT_TESTED/d' libmu_scm/tests/testsuite.at
-    # Provide libraries for mhn.
-    export LD_LIBRARY_PATH=$(pwd)/lib/.libs
-  '';
-
-  postCheck = ''
-    unset LD_LIBRARY_PATH
-  '';
 
   meta = {
     description = "Rich and powerful protocol-independent mail framework";
