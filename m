From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcat-gnu: use final attrs and no "with"
Date: Thu, 08 May 2025 05:37:54 +0000
Message-ID: <405127.patch.62e0d0135fb9@nixpkgs.nixlore.dev>
In-Reply-To: <405127@nixpkgs.nixlore.dev>
References: <405127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405127/commits/62e0d0135fb965aed9f44b08b4b08ed0d72217ab
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcat-gnu/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ne/netcat-gnu/package.nix b/pkgs/by-name/ne/netcat-gnu/package.nix
index f072cf5d2133..00fdcbe54461 100644
--- a/pkgs/by-name/ne/netcat-gnu/package.nix
+++ b/pkgs/by-name/ne/netcat-gnu/package.nix
@@ -4,21 +4,21 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "netcat-gnu";
   version = "0.7.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/netcat/netcat-${version}.tar.bz2";
-    sha256 = "1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm";
+    url = "mirror://sourceforge/netcat/netcat-${finalAttrs.version}.tar.bz2";
+    hash = "sha256:1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Utility which reads and writes data across network connections";
     homepage = "https://netcat.sourceforge.net/";
     mainProgram = "netcat";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ RossComputerGuy ];
   };
-}
+})
