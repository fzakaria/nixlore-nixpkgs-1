From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/ac/aces-container/package.nix
Date: Sat, 31 Aug 2024 23:46:12 +0000
Message-ID: <338697.patch.e66e11ce7d0b@nixpkgs.nixlore.dev>
In-Reply-To: <338697@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697/commits/e66e11ce7d0b442eff6fe3c0f3878188dfb42496
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 pkgs/by-name/ac/aces-container/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/aces-container/package.nix b/pkgs/by-name/ac/aces-container/package.nix
index 0295d2ceba24..0d55b2e74a30 100644
--- a/pkgs/by-name/ac/aces-container/package.nix
+++ b/pkgs/by-name/ac/aces-container/package.nix
@@ -5,14 +5,14 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aces-container";
   version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "ampas";
     repo = "aces_container";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-luMqXqlJ6UzoawEDmbK38lm3GHosaZm/mFJntBF54Y4=";
   };
 
@@ -28,4 +28,4 @@ stdenv.mkDerivation rec {
     mainProgram = "aces-container";
     platforms = lib.platforms.all;
   };
-}
+})
