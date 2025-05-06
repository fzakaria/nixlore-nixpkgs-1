From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] doas-keepenv: +doas
Date: Tue, 06 May 2025 17:25:52 +0000
Message-ID: <404690.patch.ee49807cea2a@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/ee49807cea2a8dc0cbcf03c58dfd6fcc612fd4f9
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 7a543bce70ce..e47960711e60 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -4,7 +4,7 @@
   coreutils,
   doas,
   makeWrapper,
-  fetchurl
+  fetchurl,
 }:
 
 stdenv.mkDerivation {
@@ -34,6 +34,7 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
       lib.makeBinPath [
         coreutils
+        doas
       ]
     }:/run/wrappers/bin/doas"
   '';
