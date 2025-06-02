From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] passh: remove usage of pname
Date: Mon, 02 Jun 2025 16:03:46 +0000
Message-ID: <413279.patch.35891e5f6561@nixpkgs.nixlore.dev>
In-Reply-To: <413279@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279/commits/35891e5f6561d3888760ef998b89d5d00e0add2c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
index 16e203f76155..97608a37b2b5 100644
--- a/pkgs/by-name/pa/passh/package.nix
+++ b/pkgs/by-name/pa/passh/package.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "passh";
   version = "2020-03-18";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ${finalAttrs.pname} $out/bin
+    cp passh $out/bin
   '';
 
   meta = with lib; {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Sshpass alternative for non-interactive ssh auth";
     license = licenses.gpl3;
     maintainers = [ maintainers.lovesegfault ];
-    mainProgram = finalAttrs.pname;
+    mainProgram = "passh";
     platforms = platforms.unix;
   };
-})
+}
