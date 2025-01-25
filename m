From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hacksaw: remove
Date: Sat, 25 Jan 2025 10:49:33 +0000
Message-ID: <376650.patch.c561dd1463a7@nixpkgs.nixlore.dev>
In-Reply-To: <376650@nixpkgs.nixlore.dev>
References: <376650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376650/commits/c561dd1463a778aae252f41fbd6f077979d1d165
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 years since the last upstream commit.  Lockfile is too old for
fetchCargoVendor.
---
 pkgs/by-name/ha/hacksaw/package.nix | 40 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ha/hacksaw/package.nix

diff --git a/pkgs/by-name/ha/hacksaw/package.nix b/pkgs/by-name/ha/hacksaw/package.nix
deleted file mode 100644
index ddf703433b11..000000000000
--- a/pkgs/by-name/ha/hacksaw/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchCrate,
-  rustPlatform,
-  pkg-config,
-  libXrandr,
-  libX11,
-  python3,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hacksaw";
-  version = "1.0.4";
-
-  nativeBuildInputs = [
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    libXrandr
-    libX11
-  ];
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-HRYTiccXU8DboAwZAr2gfzXUs8igSiFDpOEGtHpI0dA=";
-  };
-
-  cargoHash = "sha256-CDDJmWnAcXJ4wPfSPvu2DfthaFwZGZk1XXMNTA1g0+c=";
-
-  meta = with lib; {
-    description = "Lightweight selection tool for usage in screenshot scripts etc";
-    homepage = "https://github.com/neXromancers/hacksaw";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ TethysSvensson ];
-    platforms = platforms.linux;
-    mainProgram = "hacksaw";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..cbb0c7a79172 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -559,6 +559,7 @@ mapAliases {
 
   ### H ###
 
+  hacksaw = throw "'hacksaw' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   HentaiAtHome = hentai-at-home; # Added 2024-06-12
   hll2390dw-cups = throw "The hll2390dw-cups package was dropped since it was unmaintained."; # Added 2024-06-21
   hop-cli = throw "hop-cli has been removed as the service has been shut-down"; # Added 2024-08-13
