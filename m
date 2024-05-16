From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] csfml: use finalAttrs instead of rec
Date: Thu, 16 May 2024 09:02:57 +0000
Message-ID: <312161.patch.a8fc0ddeb9b1@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/a8fc0ddeb9b1b2aee44028a0262737e8bcfc0628
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sigmanificient <edhyjox@gmail.com>
---
 pkgs/development/libraries/csfml/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 12d01d0e0119..c0952eec2a35 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -6,15 +6,17 @@
   sfml,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "csfml";
   version = "2.6.0";
+
   src = fetchFromGitHub {
     owner = "SFML";
     repo = "CSFML";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-wwDHuyh4zMi0XCjIK7dUWiscPA+r8zLEvomuul6nlyQ=";
   };
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ sfml ];
   cmakeFlags = [
@@ -34,4 +36,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ jpdoyle ];
     platforms = lib.platforms.linux;
   };
-}
+})
