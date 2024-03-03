From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] galaxis: 1.10 -> 1.11
Date: Sun, 03 Mar 2024 00:40:14 +0000
Message-ID: <292924.patch.a9909db7515d@nixpkgs.nixlore.dev>
In-Reply-To: <292924@nixpkgs.nixlore.dev>
References: <292924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292924/commits/a9909db7515dd11e9b101ac59569efd8fbd60159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it uses Asciidoctor!

Co-authored-by: Keto <therealketo@gmail.com>
---
 pkgs/by-name/ga/galaxis/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ga/galaxis/package.nix b/pkgs/by-name/ga/galaxis/package.nix
index d0d0baf0351a..788a7453e20f 100644
--- a/pkgs/by-name/ga/galaxis/package.nix
+++ b/pkgs/by-name/ga/galaxis/package.nix
@@ -1,27 +1,25 @@
 { lib
-, docbook_xsl
+, asciidoctor
 , fetchFromGitLab
 , ncurses
 , stdenv
-, xmlto
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "galaxis";
-  version = "1.10";
+  version = "1.11";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "galaxis";
     rev = finalAttrs.version;
-    hash = "sha256-l49JEFAyiNvQJ1qimXzd5WL5jFHaFsu7RJe8Xfp3uWw=";
+    hash = "sha256-fSzifGoSdWyFGt99slzAsqCMDoeLbBqQGXujX8QAfGc=";
   };
 
   outputs = [ "out" "man" ];
 
   nativeBuildInputs = [
-    docbook_xsl
-    xmlto
+    asciidoctor
   ];
 
   buildInputs = [
