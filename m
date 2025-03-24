From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgvecto-rs: update links in comments to new website
Date: Mon, 24 Mar 2025 15:16:41 +0000
Message-ID: <392734.patch.f875b09f1e3f@nixpkgs.nixlore.dev>
In-Reply-To: <392734@nixpkgs.nixlore.dev>
References: <392734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392734/commits/f875b09f1e3fe7404def0941bc964bb917e3efa9
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pgvecto.rs domain is no longer registered.
---
 nixos/tests/postgresql/pgvecto-rs.nix                  | 2 +-
 pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/postgresql/pgvecto-rs.nix b/nixos/tests/postgresql/pgvecto-rs.nix
index 300449617e9b..506ef921acb7 100644
--- a/nixos/tests/postgresql/pgvecto-rs.nix
+++ b/nixos/tests/postgresql/pgvecto-rs.nix
@@ -7,7 +7,7 @@
 let
   inherit (pkgs) lib;
 
-  # Test cases from https://docs.pgvecto.rs/use-cases/hybrid-search.html
+  # Test cases from https://docs.vectorchord.ai/use-case/hybrid-search.html
   test-sql = pkgs.writeText "postgresql-test" ''
     CREATE EXTENSION vectors;
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
index 800a0b1fa279..186afb088284 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
@@ -17,7 +17,7 @@
 let
   # Upstream only works with clang 16, so we're pinning it here to
   # avoid future incompatibility.
-  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
+  # See https://docs.vectorchord.ai/developers/development.html#set-up-development-environment, step 2
   clang = clang_16;
   rustPlatform' = rustPlatform // {
     bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
@@ -27,7 +27,7 @@ in
 (buildPgrxExtension.override {
   # Upstream only works with a fixed version of cargo-pgrx for each release,
   # so we're pinning it here to avoid future incompatibility.
-  # See https://docs.pgvecto.rs/developers/development.html#environment, step 6
+  # See https://docs.vectorchord.ai/developers/development.html#set-up-development-environment, step 5
   cargo-pgrx = cargo-pgrx_0_12_0_alpha_1;
   rustPlatform = rustPlatform';
 })
