From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flirt: Add update script using nix-update
Date: Sun, 08 Dec 2024 09:49:05 +0000
Message-ID: <363134.patch.dcf68b3b5d93@nixpkgs.nixlore.dev>
In-Reply-To: <363134@nixpkgs.nixlore.dev>
References: <363134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363134/commits/dcf68b3b5d9367dc335e7e4ce7a74bd9eee55d88
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flirt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flirt/package.nix b/pkgs/by-name/fl/flirt/package.nix
index a01722b656a6..120b1fd7a793 100644
--- a/pkgs/by-name/fl/flirt/package.nix
+++ b/pkgs/by-name/fl/flirt/package.nix
@@ -2,6 +2,7 @@
   rustPlatform,
   fetchFromSourcehut,
   lib,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-gVtRU+tjwf3rTei/TjUFYSMvLB9g6gNeGYO+9NBxgYQ=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "FiLe InteRacT, the file interaction tool for your command line";
     homepage = "https://git.sr.ht/~hadronized/flirt";
