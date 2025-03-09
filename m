From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versatiles: 0.14.5 -> 0.15.2
Date: Sun, 09 Mar 2025 19:28:30 +0000
Message-ID: <388512.patch.b4c52c66d8da@nixpkgs.nixlore.dev>
In-Reply-To: <388512@nixpkgs.nixlore.dev>
References: <388512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388512/commits/b4c52c66d8dafd990244470fde85ba49696d3175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index 0b1bbbc542ff..e1f29446fdc8 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -6,17 +6,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "versatiles";
-  version = "0.14.5"; # When updating: Replace with current version
+  version = "0.15.2"; # When updating: Replace with current version
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${version}"; # When updating: Replace with long commit hash of new version
-    hash = "sha256-ejMqTMGLbVr/Aaqw8U0ojV43N6t0GeWdYIcP0guAsO0="; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
+    hash = "sha256-RByNQMPx0vR7D50OiFjVSsq1G4cYvggzezUzUk/52pQ="; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ZvkuA/6TQc5CsBvjQHlVb2AFA60q6Wa5mrfxjh49uYE="; # When updating: Same as above
+  cargoHash = "sha256-NjGX60unMPWyPggitYUux1+x3EvrFq6gvNbZu7H88Yo="; # When updating: Same as above
+
+  __darwinAllowLocalNetworking = true;
 
   # Testing only necessary for the `bins` and `lib` features
   cargoTestFlags = [
@@ -26,13 +28,15 @@ rustPlatform.buildRustPackage rec {
 
   # Skip tests that require network access
   checkFlags = [
-    "--skip tools::convert::tests::test_remote1"
-    "--skip tools::convert::tests::test_remote2"
-    "--skip tools::probe::tests::test_remote"
-    "--skip tools::serve::tests::test_remote"
-    "--skip utils::io::data_reader_http"
-    "--skip utils::io::data_reader_http::tests::read_range_git"
-    "--skip utils::io::data_reader_http::tests::read_range_googleapis"
+    "--skip=tools::convert::tests::test_remote1"
+    "--skip=tools::convert::tests::test_remote2"
+    "--skip=tools::probe::tests::test_remote"
+    "--skip=tools::serve::tests::test_remote"
+    "--skip=utils::io::data_reader_http"
+    "--skip=utils::io::data_reader_http::tests::read_range_git"
+    "--skip=utils::io::data_reader_http::tests::read_range_googleapis"
+    "--skip=io::data_reader_http::tests::read_range_git"
+    "--skip=io::data_reader_http::tests::read_range_googleapis"
   ];
 
   meta = {
