From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python312Packages.pythran: don't propagate numpy_1 or numpy_2
Date: Fri, 30 Aug 2024 06:40:48 +0000
Message-ID: <338334.patch.c3b2f24ace0d@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/c3b2f24ace0d41a3659e94490695aa55240f8321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythran/default.nix            | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index e74a9d62b210..9fa8af89d7b2 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -61,10 +61,23 @@ buildPythonPackage rec {
   dependencies = [
     ply
     gast
-    numpy
     beniget
     setuptools
   ];
+  buildInputs = [
+    numpy
+  ];
+  outputs = [
+    "out"
+    # The pythran{,-config} executables are not meant to be functional, unless
+    # used within an environment that incldues numpy, which is intentionally
+    # not propagated.
+    "bin"
+  ];
+  postInstall = ''
+    moveToOutput bin/pythran "''${!outputBin}"
+    moveToOutput bin/pythran-config "''${!outputBin}"
+  '';
 
   pythonImportsCheck = [
     "pythran"
