From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 20:53:26 +0000
Message-ID: <340596.patch.cb8c5613b191@nixpkgs.nixlore.dev>
In-Reply-To: <340596@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596/commits/cb8c5613b1919c906a061e31315f6694ea0f58a6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skops/default.nix          | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index a8c22a53f24b..f0d33093d5ef 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -10,6 +10,7 @@
   matplotlib,
   pandas,
   scikit-learn,
+  stdenv,
   streamlit,
   tabulate,
 }:
@@ -44,13 +45,18 @@ buildPythonPackage rec {
     streamlit
   ];
   pytestFlagsArray = [ "skops" ];
-  disabledTestPaths = [
-    # try to download data from Huggingface Hub:
-    "skops/hub_utils/tests"
-    "skops/card/tests"
-    # minor output formatting issue
-    "skops/card/_model_card.py"
-  ];
+  disabledTestPaths =
+    [
+      # try to download data from Huggingface Hub:
+      "skops/hub_utils/tests"
+      "skops/card/tests"
+      # minor output formatting issue
+      "skops/card/_model_card.py"
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      # Segfaults on darwin
+      "skops/io/tests/test_persist.py"
+    ];
 
   pythonImportsCheck = [ "skops" ];
 
