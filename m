From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.scipy: remove tests not failing anymore
Date: Mon, 23 Jun 2025 11:40:34 +0000
Message-ID: <419235.patch.cc642ccc8b70@nixpkgs.nixlore.dev>
In-Reply-To: <419235@nixpkgs.nixlore.dev>
References: <419235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419235/commits/cc642ccc8b70beb4b45e900ff5bdd940eb75f2a6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix          | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index ddf61714f1e3..f08228330bc7 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -143,23 +143,17 @@ buildPythonPackage {
     pytest-xdist
   ];
 
-  disabledTests =
-    [
-      "test_cumulative_simpson_against_simpson_with_default_dx"
-      # https://github.com/scipy/scipy/issues/22789
-      "test_funcs"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      # The following tests are broken on aarch64-darwin with newer compilers and library versions.
-      # See https://github.com/scipy/scipy/issues/18308
-      "test_a_b_neg_int_after_euler_hypergeometric_transformation"
-      "test_dst4_definition_ortho"
-      "test_load_mat4_le"
-      "hyp2f1_test_case47"
-      "hyp2f1_test_case3"
-      "test_uint64_max"
-      "test_large_m4" # https://github.com/scipy/scipy/issues/22466
-    ];
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    # The following tests are broken on aarch64-darwin with newer compilers and library versions.
+    # See https://github.com/scipy/scipy/issues/18308
+    "test_a_b_neg_int_after_euler_hypergeometric_transformation"
+    "test_dst4_definition_ortho"
+    "test_load_mat4_le"
+    "hyp2f1_test_case47"
+    "hyp2f1_test_case3"
+    "test_uint64_max"
+    "test_large_m4" # https://github.com/scipy/scipy/issues/22466
+  ];
 
   doCheck = !(stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin);
 
