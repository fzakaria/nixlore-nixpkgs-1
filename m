From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python312Packages.scipy: patch pyproject.toml only for numpy_1
Date: Fri, 30 Aug 2024 06:40:51 +0000
Message-ID: <338334.patch.1c94d94fa5e0@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/1c94d94fa5e0ebb3fed5bbd3aa55f87cd78de438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 4d7094006439..2a6d610806ee 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -96,12 +96,15 @@ buildPythonPackage {
   # both numpy 2 and numpy 1 should work, but they seem to worry about numpy
   # incompatibilities that we here with Nixpkgs' Python ecosystem, shouldn't
   # experience.
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'numpy>=2.0.0rc1,' 'numpy' \
-      --replace-fail "pybind11>=2.12.0,<2.13.0" "pybind11>=2.12.0" \
-  '';
-
+  postPatch =
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "pybind11>=2.12.0,<2.13.0" "pybind11>=2.12.0"
+    ''
+    + lib.optionalString (!numpy.isNumpy2) ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'numpy>=2.0.0rc1,' 'numpy'
+    '';
   build-system =
     [
       cython
