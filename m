From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] FIXUP: nixos/quickwit: Add missing entries in global lists
Date: Mon, 29 Apr 2024 18:45:17 +0000
Message-ID: <307808.patch.9818e6155709@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/9818e61557090a8b5a8a885b1c3519127f2c5ec6
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              | 1 +
 nixos/modules/services/search/quickwit.nix | 1 +
 nixos/tests/all-tests.nix                  | 1 +
 pkgs/servers/search/quickwit/default.nix   | 3 +++
 4 files changed, 6 insertions(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ef25a7f3e75a..018c153e4bb6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1232,6 +1232,7 @@
   ./services/search/meilisearch.nix
   ./services/search/opensearch.nix
   ./services/search/qdrant.nix
+  ./services/search/quickwit.nix
   ./services/search/sonic-server.nix
   ./services/search/typesense.nix
   ./services/security/aesmd.nix
diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
index 50df61770c92..3f88b0291dea 100644
--- a/nixos/modules/services/search/quickwit.nix
+++ b/nixos/modules/services/search/quickwit.nix
@@ -10,6 +10,7 @@ in
     package = mkOption {
       type = types.package;
       description = "Quickwit package to use.";
+      default = pkgs.quickwit;
     };
 
     enable = mkEnableOption "Quickwit search engine";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c9d1aa568bf..6a17047c0410 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -776,6 +776,7 @@ in {
   qtile = handleTest ./qtile.nix {};
   quake3 = handleTest ./quake3.nix {};
   quicktun = handleTest ./quicktun.nix {};
+  quickwit = handleTest ./quickwit.nix {};
   quorum = handleTest ./quorum.nix {};
   rabbitmq = handleTest ./rabbitmq.nix {};
   radarr = handleTest ./radarr.nix {};
diff --git a/pkgs/servers/search/quickwit/default.nix b/pkgs/servers/search/quickwit/default.nix
index 5e205b40bac5..f83cc3a02c48 100644
--- a/pkgs/servers/search/quickwit/default.nix
+++ b/pkgs/servers/search/quickwit/default.nix
@@ -6,6 +6,7 @@
 , protobuf
 , rust-jemalloc-sys
 , Security
+, nixosTests
 }:
 
 let
@@ -55,6 +56,8 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests.quickwit = nixosTests.quickwit;
+
   checkFlags = [
     # tries to make a network access
     "--skip=test_all_local_index"
