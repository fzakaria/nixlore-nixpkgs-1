From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python312Packages.scipy: don't propagate numpy_1
Date: Fri, 30 Aug 2024 06:40:52 +0000
Message-ID: <338334.patch.39a7f88cb569@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/39a7f88cb569af3ca38b16a9f2465d6c15e626aa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 2a6d610806ee..6f5a2e8a5d40 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -131,10 +131,12 @@ buildPythonPackage {
     pybind11
     pooch
     xsimd
+    # Intentionally not propagating it, so users will be able to use either
+    # numpy_1 or numpy_2, although only a specific numpy's headers are used
+    # during compilation.
+    numpy
   ];
 
-  dependencies = [ numpy ];
-
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
