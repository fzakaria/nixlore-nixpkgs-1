From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doxygen: clean iconv
Date: Mon, 12 Aug 2024 14:33:23 +0000
Message-ID: <334150.patch.60d8424744c2@nixpkgs.nixlore.dev>
In-Reply-To: <334150@nixpkgs.nixlore.dev>
References: <334150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334150/commits/60d8424744c2f2d575614234d0ce3ac1554364a7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iconv is now properly found by CMake,
ref. https://doxygen.nl/manual/changelog.html
---
 pkgs/development/tools/documentation/doxygen/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index c566b8f287a1..4a081b615660 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices ];
 
   cmakeFlags = [
-    "-DICONV_INCLUDE_DIR=${libiconv}/include"
     "-Duse_sys_spdlog=ON"
     "-Duse_sys_sqlite3=ON"
   ] ++ lib.optional (qt5 != null) "-Dbuild_wizard=YES";
