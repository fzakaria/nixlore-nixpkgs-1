From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] skim: add version test
Date: Sun, 01 Dec 2024 05:08:53 +0000
Message-ID: <360665.patch.1e658170c88f@nixpkgs.nixlore.dev>
In-Reply-To: <360665@nixpkgs.nixlore.dev>
References: <360665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360665/commits/1e658170c88fdf9ed9e6a4240874dad7aaf39a4d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skim/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index f2699098db37..ff5ab7bcb3da 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -6,6 +6,8 @@
   nix-update-script,
   runtimeShell,
   rustPlatform,
+  skim,
+  testers,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -56,6 +58,7 @@ rustPlatform.buildRustPackage rec {
   cargoTestFlags = lib.optional stdenv.hostPlatform.isAarch64 "--all-targets";
 
   passthru = {
+    tests.version = testers.testVersion { package = skim; };
     updateScript = nix-update-script { };
   };
 
