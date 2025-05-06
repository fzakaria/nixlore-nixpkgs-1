From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] Update package.nix
Date: Tue, 06 May 2025 17:25:47 +0000
Message-ID: <404690.patch.b071855dedf7@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/b071855dedf73d6ba88da466cdb8e8da6d7851c2
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index cac47075c81a..58c035daf021 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -33,11 +33,11 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin/
     install -m 755 doas-keepenv $out/bin
-    wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
+    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${
       lib.makeBinPath [
         coreutils
       ]
-    }:/run/wrappers/bin/doas"
+    }:/run/wrappers/bin/doas
   '';
 
   meta = {
