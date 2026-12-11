From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.175.0 -> 0.177.1
Date: Fri, 11 Dec 2026 16:30:39 +0000
Message-ID: <600896.patch.f898d89e3cd8@nixpkgs.nixlore.dev>
In-Reply-To: <600896@nixpkgs.nixlore.dev>
References: <600896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600896/commits/f898d89e3cd89ef866d6b972e9578f244e2deebc
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 2928f54b0747..1a29ffee480c 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.175.0";
+  version = "0.177.1";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-LKMtupZo+jW1wm+xZQYoWH6YUeEil71sVrdVUQDe1fo=";
+    hash = "sha256-n6pZ7ZZAmWEpQPSavk2SpHnJ85xKPnItNott/hgXn3A=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "e238de1bcd1053af0d24da373a37391f5dd4df63";
+  buildCommit = "68bee04c62461278e97c4b88a9b04770aaa8539b";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-djG9FMcOASdj817K+L/IXQdiMhFHh0NJZaE/TrnmnjU=";
+  cargoHash = "sha256-VhI0Y14sF+WoMW8TF6tJe1/Km1qcJ0P582tU1Z3zsqs=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
