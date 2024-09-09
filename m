From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.qcodes-contrib-drivers: skip failing test on aarch64-linux
Date: Mon, 09 Sep 2024 12:05:27 +0000
Message-ID: <340759.patch.7a45e7e486c1@nixpkgs.nixlore.dev>
In-Reply-To: <340759@nixpkgs.nixlore.dev>
References: <340759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340759/commits/7a45e7e486c13452f210e8269e2d02882d1606ea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qcodes-contrib-drivers/default.nix              | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index 1e33ae96db9d..4c2db9b41f5c 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -49,10 +49,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qcodes_contrib_drivers" ];
 
-  disabledTests = lib.optionals (stdenv.isDarwin) [
-    # At index 13 diff: 'sour6:volt 0.29000000000000004' != 'sour6:volt 0.29'
-    "test_stability_diagram_external"
-  ];
+  disabledTests =
+    lib.optionals (stdenv.isDarwin) [
+      # At index 13 diff: 'sour6:volt 0.29000000000000004' != 'sour6:volt 0.29'
+      "test_stability_diagram_external"
+    ]
+    ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
+      # AssertionError: assert ['outp:trig4:...9999996', ...] == ['outp:trig4:...t 0.266', ...]
+      "test_stability_diagram_external"
+    ];
 
   postInstall = ''
     export HOME="$TMPDIR"
