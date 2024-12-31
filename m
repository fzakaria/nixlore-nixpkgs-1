From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.delegator-py: refactor
Date: Tue, 31 Dec 2024 16:42:20 +0000
Message-ID: <369716.patch.398c3b0fd69c@nixpkgs.nixlore.dev>
In-Reply-To: <369716@nixpkgs.nixlore.dev>
References: <369716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369716/commits/398c3b0fd69c627a2e53d528de27914cc1d30c9f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/delegator-py/default.nix    | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/delegator-py/default.nix b/pkgs/development/python-modules/delegator-py/default.nix
index 0e4fc71161a7..a14074fe726c 100644
--- a/pkgs/development/python-modules/delegator-py/default.nix
+++ b/pkgs/development/python-modules/delegator-py/default.nix
@@ -2,29 +2,35 @@
   buildPythonPackage,
   lib,
   fetchFromGitHub,
+  setuptools,
   pexpect,
 }:
 
 buildPythonPackage rec {
   version = "0.1.1";
-  pname = "delegator.py";
+  pname = "delegator-py";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amitt001";
     repo = "delegator.py";
-    rev = "v${version}";
-    sha256 = "17n9h3xzjsfxmwclh33vc4yg3c9yzh9hfhaj12kv5ah3fy8rklwb";
+    tag = "v${version}";
+    hash = "sha256-i9OZkXcDqrKnCFJBBxP8PrHxPGF7DEgZr91p+fuAyZ4=";
   };
 
-  propagatedBuildInputs = [ pexpect ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pexpect ];
+
+  pythonImportsCheck = [ "delegator" ];
 
   # no tests in github or pypi
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Subprocesses for Humans 2.0";
     homepage = "https://github.com/amitt001/delegator.py";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
