From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: Build on OpenBSD without PAM
Date: Tue, 07 Jan 2025 08:28:55 +0000
Message-ID: <371725.patch.bde21fab9742@nixpkgs.nixlore.dev>
In-Reply-To: <371725@nixpkgs.nixlore.dev>
References: <371725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371725/commits/bde21fab97425b9ec63ed586bd3d2c28e2a2e0a4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
index a4b35cf890f1..31ddf4d3af1f 100644
--- a/pkgs/by-name/su/sudo/package.nix
+++ b/pkgs/by-name/su/sudo/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ groff ];
-  buildInputs = [ pam ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isOpenBSD) [ pam ];
 
   enableParallelBuilding = true;
 
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
     ];
     maintainers = with maintainers; [ rhendric ];
-    platforms = platforms.linux ++ platforms.freebsd;
+    platforms = platforms.linux ++ platforms.freebsd ++ platforms.openbsd;
     mainProgram = "sudo";
   };
 })
