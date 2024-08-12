From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] python311Packages.marshmallow-polyfield: modernize
Date: Mon, 12 Aug 2024 00:50:10 +0000
Message-ID: <334019.patch.cdfe7cc796c9@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/cdfe7cc796c94706d2b7db35fed03b5f23f542a6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../marshmallow-polyfield/default.nix             | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
index 0852091f4774..28fea8cedaf6 100644
--- a/pkgs/development/python-modules/marshmallow-polyfield/default.nix
+++ b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
@@ -5,6 +5,7 @@
   marshmallow,
   pythonOlder,
   pytestCheckHook,
+  pytest-cov-stub,
   setuptools,
 }:
 
@@ -22,16 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-jbpeyih2Ccw1Rk+QcXRO9AfN5B/DhZmxa/M6FzXHqqs=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--cov=marshmallow_polyfield" ""
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
+  dependencies = [ marshmallow ];
 
-  propagatedBuildInputs = [ marshmallow ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
 
   pythonImportsCheck = [ "marshmallow" ];
 
