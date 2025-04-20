From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bluefish: unbreak on GCC 14
Date: Sun, 20 Apr 2025 03:00:11 +0000
Message-ID: <400238.patch.c98e01254b5e@nixpkgs.nixlore.dev>
In-Reply-To: <400238@nixpkgs.nixlore.dev>
References: <400238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400238/commits/c98e01254b5e6ac0a18d3161f49c27130042b7b9
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluefish/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/bluefish/package.nix b/pkgs/by-name/bl/bluefish/package.nix
index 8d1f98d190ac..5fabf05d836e 100644
--- a/pkgs/by-name/bl/bluefish/package.nix
+++ b/pkgs/by-name/bl/bluefish/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  # infb_gui.c:143:61: error: implicit declaration of function 'xmlNanoHTTPFetch' [-Wimplicit-function-declaration]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   meta = {
     description = "Powerful editor targeted towards programmers and webdevelopers";
     homepage = "https://bluefish.openoffice.nl/";
