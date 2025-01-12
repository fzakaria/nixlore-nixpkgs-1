From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.meinheld: refactor
Date: Sun, 12 Jan 2025 05:15:28 +0000
Message-ID: <373119.patch.c47e7f291fd7@nixpkgs.nixlore.dev>
In-Reply-To: <373119@nixpkgs.nixlore.dev>
References: <373119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373119/commits/c47e7f291fd7017d881975a22ca5baace6ca868f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meinheld/default.nix       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index 376a59b9a493..fa0b6fccec7b 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -4,39 +4,38 @@
   pythonAtLeast,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   greenlet,
 }:
 
 buildPythonPackage rec {
   pname = "meinheld";
   version = "1.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonAtLeast "3.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "008c76937ac2117cc69e032dc69cea9f85fc605de9bac1417f447c41c16a56d6";
+    hash = "sha256-AIx2k3rCEXzGngMtxpzqn4X8YF3pusFBf0R8QcFqVtY=";
   };
 
-  patchPhase = ''
-    # Allow greenlet-1.0.0.
-    # See https://github.com/mopemope/meinheld/pull/123
-    substituteInPlace setup.py --replace "greenlet>=0.4.5,<0.5" "greenlet>=0.4.5"
-  '';
+  pythonRelaxDeps = [ "greenlet" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=implicit-function-declaration";
 
-  propagatedBuildInputs = [ greenlet ];
+  build-system = [ setuptools ];
+
+  dependencies = [ greenlet ];
 
   # No tests
   doCheck = false;
 
   pythonImportsCheck = [ "meinheld" ];
 
-  meta = with lib; {
+  meta = {
     description = "High performance asynchronous Python WSGI Web Server";
     homepage = "https://meinheld.org/";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
   };
 }
