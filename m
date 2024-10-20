From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lychee:_0.15.1_=E2=86=92_0.16.1?=
Date: Sun, 20 Oct 2024 13:28:27 +0000
Message-ID: <350028.patch.1610ea8a61c4@nixpkgs.nixlore.dev>
In-Reply-To: <350028@nixpkgs.nixlore.dev>
References: <350028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350028/commits/1610ea8a61c4318172800a2c050bb8d2f0eea606
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The tagging scheme has changed from "vNN" to "lychee-vNN".
- New terminal color tests must be skipped when building the derivation.
---
 pkgs/tools/networking/lychee/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/lychee/default.nix b/pkgs/tools/networking/lychee/default.nix
index 0ecd2a0033c9..29b0c787f4c5 100644
--- a/pkgs/tools/networking/lychee/default.nix
+++ b/pkgs/tools/networking/lychee/default.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lychee";
-  version = "0.15.1";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "lycheeverse";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-L1tvP2lZsFD2swhP1MetQFxxxA+EbrI4aDYTJwbpkVI=";
+    rev = "lychee-v${version}";
+    hash = "sha256-H8iNgyLnzgfUPEVPlDosb6l99efrzM+/RIQ7X7nh4Ks=";
   };
 
-  cargoHash = "sha256-SQ9Dgtg3TKAaj9XkpEzA13U8CumGOlpwiW+Lv6leQW4=";
+  cargoHash = "sha256-cvEAy0Tx892dsd4zeh5D0fy4hoNBaZ2Q++IStbMbUhY=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -41,6 +41,9 @@ rustPlatform.buildRustPackage rec {
     "--skip=client::tests"
     "--skip=collector::tests"
     "--skip=src/lib.rs"
+    # Color error for those tests as we are not in a tty
+    "--skip=formatters::response::color::tests::test_format_response_with_error_status"
+    "--skip=formatters::response::color::tests::test_format_response_with_ok_status"
   ];
 
   passthru.tests = {
@@ -55,7 +58,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Fast, async, stream-based link checker written in Rust";
     homepage = "https://github.com/lycheeverse/lychee";
-    downloadPage = "https://github.com/lycheeverse/lychee/releases/tag/v${version}";
+    downloadPage = "https://github.com/lycheeverse/lychee/releases/tag/lychee-v${version}";
     license = with licenses; [ asl20 mit ];
     maintainers = with maintainers; [ totoroot tuxinaut ];
     mainProgram = "lychee";
