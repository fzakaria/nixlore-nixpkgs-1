From: "Benjamin Manns" <benmanns@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove `cargo test --doc` run from dioxus-cli
Date: Sat, 09 Dec 2023 17:09:37 +0000
Message-ID: <273172.patch.c3484979ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <273172@nixpkgs.nixlore.dev>
References: <273172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273172/commits/c3484979ea7a297686a7e7f7c9db633ae30a9755
X-GitHub-Login: benmanns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/dioxus-cli/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix
index 4af0c464968d..3020da9ce0a7 100644
--- a/pkgs/development/tools/rust/dioxus-cli/default.nix
+++ b/pkgs/development/tools/rust/dioxus-cli/default.nix
@@ -34,6 +34,11 @@ rustPlatform.buildRustPackage rec {
     "--skip=server::web::proxy::test::add_proxy_trailing_slash"
   ];
 
+  # Omitted: --doc
+  # Can be removed after 0.4.3 or when https://github.com/DioxusLabs/dioxus/pull/1706 is resolved
+  # Matches upstream package test CI https://github.com/DioxusLabs/dioxus/blob/544ca5559654c8490ce444c3cbd85c1bfb8479da/Makefile.toml#L94-L108
+  cargoTestFlags = "--lib --bins --tests --examples";
+
   passthru.tests.version = testers.testVersion {
     package = dioxus-cli;
     command = "${meta.mainProgram} --version";
