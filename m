From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] hwinfo: use finalAttrs instead of rec
Date: Mon, 19 Aug 2024 20:37:00 +0000
Message-ID: <335909.patch.bda6ce193dbb@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/bda6ce193dbb49f3dabcddf1c83febbcbdb161c9
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index c1e8ceb25304..940127507824 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -10,14 +10,14 @@
   systemdMinimal,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hwinfo";
   version = "23.2";
 
   src = fetchFromGitHub {
     owner = "opensuse";
     repo = "hwinfo";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-YAhsnE1DJ5UlYAuhDxS/5IpfIJB6DrhCT3E0YiKENjU=";
   };
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # VERSION and changelog are usually generated using Git
     # unless HWINFO_VERSION is defined (see Makefile)
-    export HWINFO_VERSION="${version}"
+    export HWINFO_VERSION="${finalAttrs.version}"
     sed -i 's|^\(TARGETS\s*=.*\)\<changelog\>\(.*\)$|\1\2|g' Makefile
 
     substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
@@ -65,4 +65,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ bobvanderlinden ];
     platforms = platforms.linux;
   };
-}
+})
