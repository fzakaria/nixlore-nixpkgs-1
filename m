From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ancp-bids: unbreak and minor refactor
Date: Mon, 30 Sep 2024 01:26:33 +0000
Message-ID: <345396.patch.9d99efd61d66@nixpkgs.nixlore.dev>
In-Reply-To: <345396@nixpkgs.nixlore.dev>
References: <345396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345396/commits/9d99efd61d66163f23b198d9326e95e762042177
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ancp-bids/default.nix      | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/ancp-bids/default.nix b/pkgs/development/python-modules/ancp-bids/default.nix
index 77978e6cd19c..a595a57a5ed0 100644
--- a/pkgs/development/python-modules/ancp-bids/default.nix
+++ b/pkgs/development/python-modules/ancp-bids/default.nix
@@ -6,7 +6,6 @@
   pythonOlder,
   pytestCheckHook,
   setuptools,
-  wheel,
   numpy,
   pandas,
 }:
@@ -14,7 +13,8 @@
 buildPythonPackage rec {
   pname = "ancp-bids";
   version = "0.2.4";
-  format = "pyproject";
+  pyproject = true;
+
   disabled = pythonOlder "3.7";
 
   # `tests/data` dir missing from PyPI dist
@@ -25,19 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-c6X1gCYAezgZQP6xfQPfKW8V35F1cnTdbryEp3sZ4jw=";
   };
 
-  patches = [
-    # https://github.com/ANCPLabOldenburg/ancp-bids/pull/78
-    (fetchpatch {
-      name = "unpin-wheel-build-dependency.patch";
-      url = "https://github.com/ANCPLabOldenburg/ancp-bids/commit/6e7a0733002845aacb0152c5aacfb42054a9b65e.patch";
-      hash = "sha256-WbQRwb8Wew46OJu+zo7n4qBtgtH/Lr6x3YHAyN9ko9M=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     numpy
@@ -54,6 +42,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://ancpbids.readthedocs.io";
     description = "Read/write/validate/query BIDS datasets";
+    changelog = "https://github.com/ANCPLabOldenburg/ancp-bids/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ bcdarwin ];
   };
