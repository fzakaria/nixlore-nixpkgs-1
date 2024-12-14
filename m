From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.venusian: 3.1.0 -> 3.1.1
Date: Sat, 14 Dec 2024 08:20:01 +0000
Message-ID: <365133.patch.d259e307136c@nixpkgs.nixlore.dev>
In-Reply-To: <365133@nixpkgs.nixlore.dev>
References: <365133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365133/commits/d259e307136c3acc7eb6523a4f75dbaf08362965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/venusian/default.nix            | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/venusian/default.nix b/pkgs/development/python-modules/venusian/default.nix
index a5f6812a9455..439bc5f58b23 100644
--- a/pkgs/development/python-modules/venusian/default.nix
+++ b/pkgs/development/python-modules/venusian/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch2,
   fetchPypi,
   isPy27,
   pytestCheckHook,
@@ -11,25 +10,16 @@
 
 buildPythonPackage rec {
   pname = "venusian";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-63LNym8xOaFdyA+cldPBD4pUoLqIHu744uxbQtPuOpU=";
+    hash = "sha256-U0+zs1VmkoPrOVRYGTHl0dBx/OYdAp1Y8yGaXjpvDEE=";
   };
 
-  patches = [
-    # https://github.com/Pylons/venusian/pull/92
-    (fetchpatch2 {
-      name = "python313-compat.patch";
-      url = "https://github.com/Pylons/venusian/pull/92/commits/000b36d6968502683615da618afc3677ec8f05fc.patch?full_index=1";
-      hash = "sha256-lH4x3Fc7odV+j/sHw48BDjaZAXo+WN20omnpKPNiF7w=";
-    })
-  ];
-
   nativeBuildInputs = [ setuptools ];
 
   nativeCheckInputs = [
