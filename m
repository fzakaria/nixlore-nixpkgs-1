From: "Aos Dabbagh" <25783780+aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raffi: 0.4.0 -> 0.5.1
Date: Tue, 17 Sep 2024 18:49:52 +0000
Message-ID: <342604.patch.1f87c5602dec@nixpkgs.nixlore.dev>
In-Reply-To: <342604@nixpkgs.nixlore.dev>
References: <342604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342604/commits/1f87c5602deca7661965eae8df1c4b6751deaa5d
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #342392

This package requires at least version `1.11.0` of fuzzel as noted in
the original auto-upgrade PR above.
---
 pkgs/by-name/ra/raffi/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
index d32478ba7069..f1a692118e6e 100644
--- a/pkgs/by-name/ra/raffi/package.nix
+++ b/pkgs/by-name/ra/raffi/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "raffi";
-  version = "0.4.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "raffi";
     rev = "v${version}";
-    hash = "sha256-i4PM82vGb9Z2pwW006114/h9crokVLUpLxNjr7tgAU8=";
+    hash = "sha256-25dH6LprqcZq9Px5nFNrGHk/2Tn23TZMLVZVic0unU8=";
   };
 
-  cargoHash = "sha256-DS56H2XjEgdXC9TKLjwyfLpFHB9dUThhr8pNFEJuAZE=";
+  cargoHash = "sha256-bkNjlX8WH8+q4I+VfYZeraf2vyHtDFZQCbXzsdehCZQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -36,5 +36,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ aos ];
     mainProgram = "raffi";
     platforms = lib.platforms.linux;
+    broken = lib.versionAtLeast fuzzel.version "1.11.0";
   };
 }
