From: "Florentin Eckl" <ecklf@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-lambda: add passthru.updateScript
Date: Mon, 15 Jan 2024 19:08:36 +0000
Message-ID: <281201.patch.e4956fb21fed@nixpkgs.nixlore.dev>
In-Reply-To: <281201@nixpkgs.nixlore.dev>
References: <281201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281201/commits/e4956fb21fed98e1b57b9563305a150cb51e9bc5
X-GitHub-Login: ecklf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-lambda/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index 40dc1b75e5c1..c93679d63d05 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -10,6 +10,7 @@
 , CoreServices
 , Security
 , zig
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -64,6 +65,8 @@ rustPlatform.buildRustPackage rec {
 
   CARGO_LAMBDA_BUILD_INFO = "(nixpkgs)";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A Cargo subcommand to help you work with AWS Lambda";
     homepage = "https://cargo-lambda.info";
