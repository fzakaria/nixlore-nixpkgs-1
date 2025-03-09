From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ragenix: 0-unstable-2024-09-19 -> 2025.03.09
Date: Sun, 09 Mar 2025 20:21:58 +0000
Message-ID: <388521.patch.182f42923c4a@nixpkgs.nixlore.dev>
In-Reply-To: <388521@nixpkgs.nixlore.dev>
References: <388521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388521/commits/182f42923c4ae1bc2a087a39c30cc52a96164eae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ragenix/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
index cd1fffcd2fb3..50fb8f42c5be 100644
--- a/pkgs/by-name/ra/ragenix/package.nix
+++ b/pkgs/by-name/ra/ragenix/package.nix
@@ -5,18 +5,18 @@
   nix,
   installShellFiles,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ragenix";
-  version = "0-unstable-2024-09-19";
+  version = "2025.03.09";
 
   src = fetchFromGitHub {
     owner = "yaxitech";
     repo = "ragenix";
-    rev = "687ee92114bce9c4724376cf6b21235abe880bfa";
-    hash = "sha256-03XIEjHeZEjHXctsXYUB+ZLQmM0WuhR6qWQjwekFk/M=";
+    tag = finalAttrs.version;
+    hash = "sha256-iQf1WdNxaApOFHIx4RLMRZ4f8g+8Xp0Z1/E/Mz2rLxY=";
   };
 
-  cargoHash = "sha256-NO0VpLZTGjddh1aESulAx4pP4k1vdDm1+oCmf/ybuO4=";
+  cargoHash = "sha256-aM7kjyJJ8h4Yd1k2FTE8Vk/ezAXcCbfdAPxuNewptNQ=";
   useFetchCargoVendor = true;
 
   RAGENIX_NIX_BIN_PATH = lib.getExe nix;
@@ -54,4 +54,4 @@ rustPlatform.buildRustPackage {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "ragenix";
   };
-}
+})
