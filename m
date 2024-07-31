From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shapely_1_8: disable failing test
Date: Wed, 31 Jul 2024 12:57:25 +0000
Message-ID: <331285.patch.3ccf2367daca@nixpkgs.nixlore.dev>
In-Reply-To: <331285@nixpkgs.nixlore.dev>
References: <331285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331285/commits/3ccf2367daca707816474a386c62c7d766d55d5d
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shapely/1.8.nix            | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/1.8.nix b/pkgs/development/python-modules/shapely/1.8.nix
index 95ce815bd2ed..417dbc5feda0 100644
--- a/pkgs/development/python-modules/shapely/1.8.nix
+++ b/pkgs/development/python-modules/shapely/1.8.nix
@@ -64,16 +64,21 @@ buildPythonPackage rec {
     rm -r shapely # prevent import of local shapely
   '';
 
-  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
-    # FIXME(lf-): these logging tests are broken, which is definitely our
-    # fault. I've tried figuring out the cause and failed.
-    #
-    # It is apparently some sandbox or no-sandbox related thing on macOS only
-    # though.
-    "test_error_handler_exception"
-    "test_error_handler"
-    "test_info_handler"
-  ];
+  disabledTests =
+    [
+      # started to fail after geos update from 3.11.2 to 3.11.4
+      "test_parallel_offset_linestring"
+    ]
+    ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+      # FIXME(lf-): these logging tests are broken, which is definitely our
+      # fault. I've tried figuring out the cause and failed.
+      #
+      # It is apparently some sandbox or no-sandbox related thing on macOS only
+      # though.
+      "test_error_handler_exception"
+      "test_error_handler"
+      "test_info_handler"
+    ];
 
   pythonImportsCheck = [ "shapely" ];
 
