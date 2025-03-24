From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresqlPackages.{pgvectorscale,pgx_ulid}: pin cargo-pgrx 0.12.6
Date: Mon, 24 Mar 2025 13:10:01 +0000
Message-ID: <392710.patch.40c358076c7f@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710/commits/40c358076c7f35516d914a291d7ef72276c6fd3c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/pgvectorscale/package.nix | 9 ++++++++-
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix             | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
index c4e8514f7b8f..236460ade8b0 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
@@ -1,12 +1,19 @@
 {
   buildPgrxExtension,
+  cargo-pgrx_0_12_6,
   postgresql,
   fetchFromGitHub,
   lib,
   postgresqlTestExtension,
 }:
 
-buildPgrxExtension (finalAttrs: {
+let
+  buildPgrxExtension' = buildPgrxExtension.override {
+    # Upstream only works with a fixed minor version of cargo-pgrx for each release.
+    cargo-pgrx = cargo-pgrx_0_12_6;
+  };
+in
+buildPgrxExtension' (finalAttrs: {
   pname = "pgvectorscale";
   version = "0.7.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
index 68fa56b77ef1..7f0a9f3cea2b 100644
--- a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -1,12 +1,19 @@
 {
   buildPgrxExtension,
+  cargo-pgrx_0_12_6,
   fetchFromGitHub,
   lib,
   nix-update-script,
   postgresql,
   util-linux,
 }:
-buildPgrxExtension (finalAttrs: {
+let
+  buildPgrxExtension' = buildPgrxExtension.override {
+    # Upstream only works with a fixed minor version of cargo-pgrx for each release.
+    cargo-pgrx = cargo-pgrx_0_12_6;
+  };
+in
+buildPgrxExtension' (finalAttrs: {
   inherit postgresql;
 
   pname = "pgx_ulid";
