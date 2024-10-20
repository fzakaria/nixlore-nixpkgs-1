From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalist: 1.0.0-unstable-2024-06-15 -> 1.0.1
Date: Sun, 20 Oct 2024 04:43:49 +0000
Message-ID: <349921.patch.c687c5fe4c5d@nixpkgs.nixlore.dev>
In-Reply-To: <349921@nixpkgs.nixlore.dev>
References: <349921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349921/commits/c687c5fe4c5d6bf0de94a3c16cfe6c1d79ffba4a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/journalist/package.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
index 6e43151092a0..9c5e9a9fc42c 100644
--- a/pkgs/by-name/jo/journalist/package.nix
+++ b/pkgs/by-name/jo/journalist/package.nix
@@ -1,34 +1,21 @@
 {
   lib,
   buildGoModule,
-  fetchpatch,
   fetchFromGitHub,
 }:
 
 buildGoModule rec {
   pname = "journalist";
-  version = "1.0.0-unstable-2024-06-15";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "mrusme";
     repo = "journalist";
-    rev = "93781b1278e271995769f576b74fee794a19de14";
-    hash = "sha256-RRo9AEaHJPzN9+oW5kIBUNCPVdFkY2USOIZeUts8P/M=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-3MnkndG2c4P3oprIRbzj26oAutEmAgsUx8mjlaDLrkI=";
   };
 
-  overrideModAttrs = _oldAttrs: {
-    patches = [
-      # fix go.sum by adding missing module
-      # see https://github.com/mrusme/journalist/pull/18
-      (fetchpatch {
-        name = "fix-go-sum.patch";
-        url = "https://github.com/mrusme/journalist/commit/546585222993586057a12ab4e9b38000c537f6cf.patch";
-        hash = "sha256-+QZhP/Har5UVi1pvqB6wWY0+xKqP0B8QukCcNlGkqxQ=";
-      })
-    ];
-  };
-
-  vendorHash = "sha256-fEHVc9kRbeeXICWhJshLp9JK/ICBR/RB5SVChJzSXpI=";
+  vendorHash = "sha256-2EJ96dhhU7FZxMkHOmQo79WCHu8U1AGgFf47FIuQdek=s";
 
   ldflags = [
     "-s"
@@ -39,6 +26,7 @@ buildGoModule rec {
   meta = {
     description = "RSS aggregator";
     homepage = "https://github.com/mrusme/journalist";
+    changelog = "https://github.com/mrusme/journalist/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "journalist";
