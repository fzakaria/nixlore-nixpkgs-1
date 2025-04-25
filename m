From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ubelt: disable import_module_from_name test
Date: Fri, 25 Apr 2025 18:36:29 +0000
Message-ID: <401838.patch.024a23d3ed90@nixpkgs.nixlore.dev>
In-Reply-To: <401838@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838/commits/024a23d3ed90685a4c7891b01256e4bada0412ae
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ubelt/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ubelt/default.nix b/pkgs/development/python-modules/ubelt/default.nix
index 9c501d0e5594..6e13c8d25ea9 100644
--- a/pkgs/development/python-modules/ubelt/default.nix
+++ b/pkgs/development/python-modules/ubelt/default.nix
@@ -51,11 +51,16 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # fail due to sandbox environment
-    "CacheStamp.expired"
-    "userhome"
-  ];
+  disabledTests =
+    [
+      # fails on python 3.13, see https://github.com/Erotemic/ubelt/issues/157
+      "import_module_from_name"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # fail due to sandbox environment
+      "CacheStamp.expired"
+      "userhome"
+    ];
 
   pythonImportsCheck = [ "ubelt" ];
 
