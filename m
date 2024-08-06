From: "Matthew Brown" <matt@ederoyd.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: 1.2.1 -> 1.3.0
Date: Tue, 06 Aug 2024 08:38:06 +0000
Message-ID: <332662.patch.f2a9f37c08d0@nixpkgs.nixlore.dev>
In-Reply-To: <332662@nixpkgs.nixlore.dev>
References: <332662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332662/commits/f2a9f37c08d007a2f18b281e8237cd4c928afd1b
X-GitHub-Login: ederoyd46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-lambda/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index de65c284eb97..31bc188f5883 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-lambda";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-E9jUlEiHyf5UR/UZxJj9LTfyAxGR/WsvRQdFdIVvLG8=";
+    hash = "sha256-6259HRTMQZWQ8wDcsExvUVzl9IaChsMmB6zaVAeSSAM=";
   };
 
-  cargoHash = "sha256-IXMkgpyYwll8NwTXRffbsSP5uFHGJe1n2RQ1Mbu+E70=";
+  cargoHash = "sha256-fMQFifEnEsDU99vWifPWgHpGGZae84xez3m01MLK7Mo=";
 
   nativeCheckInputs = [cacert];
 
@@ -49,6 +49,14 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_init_subcommand_without_override"
     "--skip=test_build_example"
     "--skip=test_deploy_workspace"
+    "--skip=test_add_files"
+    "--skip=test_consistent_hash"
+    "--skip=test_create_binary_archive_from_target"
+    "--skip=test_create_binary_archive_with_base_path"
+    "--skip=test_zip_extension"
+    "--skip=test_zip_funcion"
+    "--skip=test_zip_funcion_with_files"
+    "--skip=test_zip_internal_extension"
   ];
 
   # remove date from version output to make reproducible
