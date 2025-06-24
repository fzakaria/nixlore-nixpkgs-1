From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeorion: 0.5.0.1-unstable-2024-07-28 -> 0.5.1.1
Date: Tue, 24 Jun 2025 20:33:43 +0000
Message-ID: <419683.patch.5a388a9a097d@nixpkgs.nixlore.dev>
In-Reply-To: <419683@nixpkgs.nixlore.dev>
References: <419683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419683/commits/5a388a9a097dc339ff24ccbcbaf13e130b9e72c0
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/fr/freeorion/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index dff37f9b7ea8..1b3b55582546 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -23,17 +23,15 @@
   libxslt,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "freeorion";
-  version = "0.5.0.1-unstable-2024-07-28";
+  version = "0.5.1.1";
 
   src = fetchFromGitHub {
     owner = "freeorion";
     repo = "freeorion";
-    # Current `release-0.5` commit to pick up Boost and GCC 14 fixes
-    # until another release is cut.
-    rev = "dc3d6a4f01aa78229c419fa17b4e383f73b024e2";
-    hash = "sha256-9yPk77YeYkGMJqrlDYRTUMDKMWpxUXhVCnHhomiUc/A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0z3EPiSlViWQzpUu6+4IZ3ih0pbwdkZWAiVPsVcJr8o=";
   };
 
   buildInputs = [
@@ -93,4 +91,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     maintainers = with maintainers; [ tex ];
   };
-}
+})
