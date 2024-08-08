From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] casadi: always set PYTHON_PREFIX, using `placeholder "out"`.
Date: Thu, 08 Aug 2024 21:55:02 +0000
Message-ID: <333314.patch.098a7874e21c@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/098a7874e21c64c118c100801f6b189b49fa6f1b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casadi/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index 5daae3e76b19..9c39449704df 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -155,6 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "WITH_PYTHON" pythonSupport)
     (lib.cmakeBool "WITH_PYTHON3" pythonSupport)
+    # We don't mind always setting this cmake variable, it will be read only if
+    # pythonSupport is enabled.
+    "-DPYTHON_PREFIX=${placeholder "out"}/${python3Packages.python.sitePackages}"
     (lib.cmakeBool "WITH_JSON" false)
     (lib.cmakeBool "WITH_INSTALL_INTERNAL_HEADERS" true)
     (lib.cmakeBool "INSTALL_INTERNAL_HEADERS" true)
@@ -201,11 +204,6 @@ stdenv.mkDerivation (finalAttrs: {
     #(lib.cmakeBool "WITH_ALPAQA" true)  # this requires casadi...
   ];
 
-  # I don't know how to pass absolute $out path from cmakeFlags
-  postConfigure = lib.optionalString pythonSupport ''
-    cmake -DPYTHON_PREFIX=$out/${python3Packages.python.sitePackages} ..
-  '';
-
   doCheck = true;
 
   meta = {
