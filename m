From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python311Packages.construct: add optional-dependencies
Date: Thu, 16 Nov 2023 08:24:11 +0000
Message-ID: <267848.patch.6d09614b3a32@nixpkgs.nixlore.dev>
In-Reply-To: <267848@nixpkgs.nixlore.dev>
References: <267848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267848/commits/6d09614b3a320d149ad7b072ff3706c6db68f939
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/construct/default.nix        | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index c5d3ff901af5..d09ba5ffb8c4 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -3,6 +3,7 @@
 , arrow
 , buildPythonPackage
 , cloudpickle
+, cryptography
 , fetchFromGitHub
 , lz4
 , numpy
@@ -36,13 +37,19 @@ buildPythonPackage rec {
     lz4
   ];
 
+  passthru.optional-dependencies = {
+    extras = [
+      arrow
+      cloudpickle
+      cryptography
+      numpy
+      ruamel-yaml
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
-    numpy
-    arrow
-    ruamel-yaml
-    cloudpickle
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   pythonImportsCheck = [
     "construct"
