From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trackballs: modernize
Date: Tue, 15 Apr 2025 08:05:39 +0000
Message-ID: <398793.patch.0c673a8c3011@nixpkgs.nixlore.dev>
In-Reply-To: <398793@nixpkgs.nixlore.dev>
References: <398793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398793/commits/0c673a8c30114d111c27cd9b3a335e31e90c9e04
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trackballs/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tr/trackballs/package.nix b/pkgs/by-name/tr/trackballs/package.nix
index c01235a7a806..fa1f14d7d06c 100644
--- a/pkgs/by-name/tr/trackballs/package.nix
+++ b/pkgs/by-name/tr/trackballs/package.nix
@@ -14,15 +14,15 @@
   libGL,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "trackballs";
   version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "trackballs";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-JKSiNe5mu8rRztUhduGFY6IsSMx6VyBqKcGO5EssI+8=";
+    repo = "trackballs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JKSiNe5mu8rRztUhduGFY6IsSMx6VyBqKcGO5EssI+8=";
   };
 
   postPatch = ''
@@ -42,12 +42,12 @@ stdenv.mkDerivation rec {
     libGL
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://trackballs.github.io/";
     description = "3D Marble Madness clone";
     mainProgram = "trackballs";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     # Music is licensed under Ethymonics Free Music License.
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
   };
-}
+})
