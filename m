From: "Benjamin Manns" <benmanns@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Pass cargoTestFlags as array
Date: Sat, 09 Dec 2023 17:09:38 +0000
Message-ID: <273172.patch.022fc378aaee@nixpkgs.nixlore.dev>
In-Reply-To: <273172@nixpkgs.nixlore.dev>
References: <273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273172/commits/022fc378aaeefe09ae4c7e3bfcf772f7cddcc9cc
X-GitHub-Login: benmanns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/dioxus-cli/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix
index 3020da9ce0a7..5243203f1926 100644
--- a/pkgs/development/tools/rust/dioxus-cli/default.nix
+++ b/pkgs/development/tools/rust/dioxus-cli/default.nix
@@ -37,7 +37,12 @@ rustPlatform.buildRustPackage rec {
   # Omitted: --doc
   # Can be removed after 0.4.3 or when https://github.com/DioxusLabs/dioxus/pull/1706 is resolved
   # Matches upstream package test CI https://github.com/DioxusLabs/dioxus/blob/544ca5559654c8490ce444c3cbd85c1bfb8479da/Makefile.toml#L94-L108
-  cargoTestFlags = "--lib --bins --tests --examples";
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+    "--tests"
+    "--examples"
+  ];
 
   passthru.tests.version = testers.testVersion {
     package = dioxus-cli;
