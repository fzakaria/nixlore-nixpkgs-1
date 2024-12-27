From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sfeed: modernize
Date: Fri, 27 Dec 2024 00:50:41 +0000
Message-ID: <368455.patch.b915f84168c3@nixpkgs.nixlore.dev>
In-Reply-To: <368455@nixpkgs.nixlore.dev>
References: <368455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368455/commits/b915f84168c3c6a782d8b2e338862820724261cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfeed/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sf/sfeed/package.nix b/pkgs/by-name/sf/sfeed/package.nix
index fe66ee679b6f..87a1dd0ba2f7 100644
--- a/pkgs/by-name/sf/sfeed/package.nix
+++ b/pkgs/by-name/sf/sfeed/package.nix
@@ -5,14 +5,14 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sfeed";
   version = "2.1";
 
   src = fetchgit {
     url = "git://git.codemadness.org/sfeed";
-    rev = version;
-    sha256 = "sha256-KVZsVCTkwyOVr37vIXbiPjQLnb9lbuIlNxpZNvHxbEo=";
+    tag = finalAttrs.version;
+    hash = "sha256-KVZsVCTkwyOVr37vIXbiPjQLnb9lbuIlNxpZNvHxbEo=";
   };
 
   buildInputs = [ ncurses ];
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   # otherwise does not find SIGWINCH
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://codemadness.org/sfeed-simple-feed-parser.html";
     description = "RSS and Atom parser (and some format programs)";
     longDescription = ''
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
       to import and export OPML and to fetch, filter, merge and order feed
       items.
     '';
-    license = licenses.isc;
-    maintainers = [ maintainers.matthiasbeyer ];
-    platforms = platforms.all;
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+    platforms = lib.platforms.all;
   };
-}
+})
