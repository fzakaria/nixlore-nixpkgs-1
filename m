From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flutter_rust_bridge_codegen: skip timeout tests on darwin
Date: Tue, 24 Jun 2025 17:27:57 +0000
Message-ID: <419632.patch.61eda88c6584@nixpkgs.nixlore.dev>
In-Reply-To: <419632@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632/commits/61eda88c6584429039f5093e220cd724d2cf3dbc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flutter_rust_bridge_codegen/package.nix  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
index bc0062a725ae..58f17d508f71 100644
--- a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
+++ b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   cargo-expand,
+  stdenv,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "flutter_rust_bridge_codegen";
@@ -26,11 +27,17 @@ rustPlatform.buildRustPackage rec {
 
   # needed to run text (see https://github.com/fzyzcjy/flutter_rust_bridge/blob/ae970bfafdf80b9eb283a2167b972fb2e6504511/frb_codegen/src/library/utils/logs.rs#L43)
   logLevel = "debug";
-  checkFlags = [
-    # Disabled because these tests need a different version of anyhow than the package itself
-    "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
-    "--skip=tests::test_execute_generate_on_frb_example_pure_dart"
-  ];
+  checkFlags =
+    [
+      # Disabled because these tests need a different version of anyhow than the package itself
+      "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
+      "--skip=tests::test_execute_generate_on_frb_example_pure_dart"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Timeout on darwin, not related to networking in sandbox
+      "--skip=library::codegen::controller::tests::test_run_with_watch"
+      "--skip=library::codegen::generator::api_dart::tests::test_functions"
+    ];
 
   meta = {
     mainProgram = "flutter_rust_bridge_codegen";
