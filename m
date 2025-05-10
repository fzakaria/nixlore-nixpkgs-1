From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tuistash: add `nix-update-script` to `passthru.updateScript`
Date: Sat, 10 May 2025 16:40:10 +0000
Message-ID: <405939.patch.382392669964@nixpkgs.nixlore.dev>
In-Reply-To: <405939@nixpkgs.nixlore.dev>
References: <405939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405939/commits/3823926699649fe8e4df7ceca63c0e3ef8b36dfe
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuistash/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tu/tuistash/package.nix b/pkgs/by-name/tu/tuistash/package.nix
index 957ee6f03c4e..fbcfdb3239b8 100644
--- a/pkgs/by-name/tu/tuistash/package.nix
+++ b/pkgs/by-name/tu/tuistash/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  nix-update-script,
   rustPlatform,
 }:
 
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-mLtzdWHC7HN+hju71WQQZ4nJDMzybEfjzckbfeu32Qo=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Terminal User Interface for Logstash";
     homepage = "https://github.com/edmocosta/tuistash";
