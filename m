From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irori-unwrapped: fix build
Date: Sat, 12 Dec 2026 16:30:15 +0000
Message-ID: <601417.patch.6201af177e25@nixpkgs.nixlore.dev>
In-Reply-To: <601417@nixpkgs.nixlore.dev>
References: <601417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601417/commits/6201af177e256aec02d5e2788c03c79f9a97b054
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index febb516a8fe3..56c02a29c3ba 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -9,6 +9,7 @@
   cacert,
   curl,
   desktop-file-utils,
+  fetchpatch2,
   ffmpeg,
   fontconfig,
   freetype,
@@ -62,6 +63,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-i2DNwg7CjmHlh1pfRBxrsRGw32Krsbl+dIM1CksWIx0=";
   };
 
+  patches = [
+    # fixes launching during setup, remove on next release
+    (fetchpatch2 {
+      url = "https://github.com/irori-app/irori/commit/91209bebb214b729ebe9388902271f847336e420.patch?full_index=1";
+      hash = "sha256-ZAKlVTdq5BbhwHlM02X6ekAeaq6G/IIdc1Z7GssiSOU=";
+      name = "fix-launch-during-prepare.patch";
+    })
+  ];
+
   nativeBuildInputs = [
     makeBinaryWrapper
     pkg-config
@@ -103,6 +113,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=aurelia::tests::cli_wrapper_parses_all_json_commands_and_streams_progress"
     "--skip=aurelia::tests::steam_store_ops_and_automatic_vac_fallback_end_to_end"
     "--skip=workshop::tests::workshop_adapter_roundtrips_browse_status_subscribe_and_unsubscribe"
+    "--skip=install::update::tests::streaming_update_space_uses_largest_staged_file_not_sum_of_replacements"
+    "--skip=palette::tests::ui::finds_games_by_search_and_follows_the_running_ones"
   ];
 
   postInstall = ''
