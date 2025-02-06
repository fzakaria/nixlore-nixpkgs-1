From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-lambda: fix darwin sandbox issues
Date: Thu, 06 Feb 2025 17:29:31 +0000
Message-ID: <379874.patch.cc11bdd9c68e@nixpkgs.nixlore.dev>
In-Reply-To: <379874@nixpkgs.nixlore.dev>
References: <379874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379874/commits/cc11bdd9c68e854122a8533658dbc02c68449762
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-lambda/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
index 6f6aa2ca5366..006da2416bcd 100644
--- a/pkgs/by-name/ca/cargo-lambda/package.nix
+++ b/pkgs/by-name/ca/cargo-lambda/package.nix
@@ -53,6 +53,14 @@ rustPlatform.buildRustPackage rec {
 
   CARGO_LAMBDA_BUILD_INFO = "(nixpkgs)";
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fails in darwin sandbox, first because of trying to listen to a port on
+    # localhost. While this would be fixed by `__darwinAllowLocalNetworking = true;`,
+    # they then fail with other I/O issues.
+    "--skip=test::test_download_example"
+    "--skip=test::test_download_example_with_cache"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
