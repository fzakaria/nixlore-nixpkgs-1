From: "wilhelmines" <mail@aesz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] versatiles: specified tests to speed up compiling process
Date: Mon, 21 Oct 2024 14:25:18 +0000
Message-ID: <350252.patch.85af1378a58f@nixpkgs.nixlore.dev>
In-Reply-To: <350252@nixpkgs.nixlore.dev>
References: <350252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350252/commits/85af1378a58f14cdb6bda81ba15c0e06e948f285
X-GitHub-Login: wilhelmines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index e65333244dc0..62c69cd02438 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -17,8 +17,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-SeTDfxoIVTWXI1miolHthIhgBWDtFtPEMWGjmFl/f4o="; # When updating: Same as above
 
+  # Testing only necessary for the `bins` and `lib` features
+  cargoTestFlags = [
+    "--bins"
+    "--lib"
+  ];
+
+  # Skip tests that require network access
   checkFlags = [
-    # Skip tests that require network access
     "--skip tools::convert::tests::test_remote1"
     "--skip tools::convert::tests::test_remote2"
     "--skip tools::probe::tests::test_remote"
