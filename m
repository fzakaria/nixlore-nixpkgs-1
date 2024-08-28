From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.pyopencl: updated comments regarding tests
Date: Wed, 28 Aug 2024 12:29:15 +0000
Message-ID: <337923.patch.53cdf12e18fd@nixpkgs.nixlore.dev>
In-Reply-To: <337923@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923/commits/53cdf12e18fdd60733b5543b1da2fbbbd9e6b3c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 4662b86f1e2c..6ec97843fa8f 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -68,11 +68,12 @@ buildPythonPackage rec {
   preCheck = ''
     export HOME=$(mktemp -d)
 
-    # import from $out
-    rm -r pyopencl
+    # https://github.com/NixOS/nixpkgs/issues/255262
+    cd $out
   '';
 
-  # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
+  # https://github.com/inducer/pyopencl/issues/784 Note that these failing
+  # tests are all the tests that are available.
   doCheck = false;
 
   pythonImportsCheck = [
