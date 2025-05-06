From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:50 +0000
Message-ID: <404690.patch.c23016729e6a@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/c23016729e6ac1701245933174281f8220cdd76a
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index a629c71c6dbf..b7c33d12a19f 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "stas-badzi";
     repo = "doas-keepenv";
-    tag = "${version};
+    tag = "${version}";
     sha256 = "15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
   };
 
@@ -33,11 +33,11 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin/
     install -m 755 doas-keepenv $out/bin
-    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${
+    wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
       lib.makeBinPath [
         coreutils
       ]
-    }:/run/wrappers/bin/doas
+    }:/run/wrappers/bin/doas"
   '';
 
   meta = {
