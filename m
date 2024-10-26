From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] cargo-modules: 0.16.8 -> 0.19.1
Date: Sat, 26 Oct 2024 00:16:02 +0000
Message-ID: <351309.patch.6e6270a45ac2@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/6e6270a45ac294ec238031b7e725014f36c9b82e
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-modules/default.nix      | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-modules/default.nix b/pkgs/development/tools/rust/cargo-modules/default.nix
index da236481f45d..b99b506c6111 100644
--- a/pkgs/development/tools/rust/cargo-modules/default.nix
+++ b/pkgs/development/tools/rust/cargo-modules/default.nix
@@ -2,26 +2,31 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-modules";
-  version = "0.16.8";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "regexident";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-F1hVKktU9zhdxXWhpLgymehJQlOX6WbXL2cqQGB+Y5k=";
+    repo = "cargo-modules";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2wA34rQHHAvx+5NhmtugnGTMZ2Sj8MNpdkkIJhDK1HM=";
   };
 
-  cargoHash = "sha256-j3AYWKq7SrlNlsY7A80iwcWKW8wi6hx0U9UwDIQkXZs=";
+  cargoHash = "sha256-3R7rFkA2tObJZk5ypWPpMojEZvrDgKZsc1dN1wBJ63A=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices
   ];
 
   checkFlags = [
-    "--skip=cfg_test::smoke"
+    "--skip=cfg_test::with_tests::smoke"
+    "--skip=cfg_test::without_tests::smoke"
     "--skip=colors::ansi::smoke"
     "--skip=colors::plain::smoke"
     "--skip=colors::truecolor::smoke"
+    "--skip=fields::enum_fields"
+    "--skip=fields::struct_fields"
+    "--skip=fields::tuple_fields"
+    "--skip=fields::union_fields"
     "--skip=focus_on::glob_path::smoke"
     "--skip=focus_on::self_path::smoke"
     "--skip=focus_on::simple_path::smoke"
@@ -34,10 +39,6 @@ rustPlatform.buildRustPackage rec {
     "--skip=selection::no_modules::smoke"
     "--skip=selection::no_traits::smoke"
     "--skip=selection::no_types::smoke"
-    "--skip=fields::enum_fields"
-    "--skip=fields::struct_fields"
-    "--skip=fields::tuple_fields"
-    "--skip=fields::union_fields"
   ];
 
   meta = with lib; {
