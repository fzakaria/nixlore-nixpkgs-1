From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eyedropper: modernize
Date: Mon, 24 Mar 2025 02:15:57 +0000
Message-ID: <392592.patch.45aa4ef21182@nixpkgs.nixlore.dev>
In-Reply-To: <392592@nixpkgs.nixlore.dev>
References: <392592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392592/commits/45aa4ef21182ea507f4786649023ee18b327ece2
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ey/eyedropper/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ey/eyedropper/package.nix b/pkgs/by-name/ey/eyedropper/package.nix
index 54cb6e58e484..daf784ab28d5 100644
--- a/pkgs/by-name/ey/eyedropper/package.nix
+++ b/pkgs/by-name/ey/eyedropper/package.nix
@@ -18,20 +18,19 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "eyedropper";
   version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "FineFindus";
     repo = "eyedropper";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-t/OFA4oDXtnMmyFptG7zsGW5ubaSNrSnaDR1l9nVbLQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
+    inherit (finalAttrs) pname src version;
     hash = "sha256-39BWpyGhX6fYzxwrodiK1A3ASuRiI7tOA+pSKu8Bx5Q=";
   };
 
@@ -61,10 +60,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Pick and format colors";
     homepage = "https://github.com/FineFindus/eyedropper";
-    changelog = "https://github.com/FineFindus/eyedropper/releases/tag/v${version}";
+    changelog = "https://github.com/FineFindus/eyedropper/releases/tag/v${finalAttrs.version}";
     mainProgram = "eyedropper";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ zendo ] ++ lib.teams.gnome-circle.members;
   };
-}
+})
