From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripunzip: 2.0.0 -> 2.0.1
Date: Sat, 01 Feb 2025 10:21:29 +0000
Message-ID: <378489.patch.3f07e819c0d5@nixpkgs.nixlore.dev>
In-Reply-To: <378489@nixpkgs.nixlore.dev>
References: <378489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378489/commits/3f07e819c0d59ba37b633abce4c0a508e4be2bf7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/ripunzip/releases/tag/v2.0.1
---
 pkgs/by-name/ri/ripunzip/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ripunzip/package.nix b/pkgs/by-name/ri/ripunzip/package.nix
index 5071f03953dd..55414588e632 100644
--- a/pkgs/by-name/ri/ripunzip/package.nix
+++ b/pkgs/by-name/ri/ripunzip/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ripunzip";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "ripunzip";
     rev = "v${version}";
-    hash = "sha256-O9R7SmhKQ6VB9TWbLsQmK/0tDWhJ1QWIPwW7VtibqAk=";
+    hash = "sha256-Y4p3CFE8MyEQJ/af0g2/EL4kto/VZABvD5OS0rRuo8g=";
   };
 
-  cargoHash = "sha256-1ZHAbJIWRQh876rshMYeuCz7UMlwdqrScO0eIkGjZao=";
+  cargoHash = "sha256-5KHF5x4papscMFeXbFYQ+Qyso5YtMoIOO+cq8Omrbs8=";
 
   buildInputs =
     [ openssl ]
@@ -35,6 +35,21 @@ rustPlatform.buildRustPackage rec {
     );
   nativeBuildInputs = [ pkg-config ];
 
+  checkFlags = [
+    # Skip tests involving network
+    "--skip=unzip::http_range_reader::tests::test_with_accept_range"
+    "--skip=unzip::http_range_reader::tests::test_without_accept_range"
+    "--skip=unzip::seekable_http_reader::tests::test_big_readahead"
+    "--skip=unzip::seekable_http_reader::tests::test_random_access"
+    "--skip=unzip::seekable_http_reader::tests::test_small_readahead"
+    "--skip=unzip::seekable_http_reader::tests::test_unlimited_readahead"
+    "--skip=unzip::tests::test_extract_biggish_zip_from_ranges_server"
+    "--skip=unzip::tests::test_extract_from_server"
+    "--skip=unzip::tests::test_small_zip_from_no_content_length_server"
+    "--skip=unzip::tests::test_small_zip_from_no_range_server"
+    "--skip=unzip::tests::test_small_zip_from_ranges_server"
+  ];
+
   setupHook = ./setup-hook.sh;
 
   passthru.tests = {
