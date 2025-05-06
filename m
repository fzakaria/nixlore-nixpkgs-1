From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:46 +0000
Message-ID: <404690.patch.c6c7e2a6c006@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/c6c7e2a6c00635ad503be09cd831935114aba033
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 8104a3040f3a..cac47075c81a 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation {
     mkdir -p $out/bin/
     install -m 755 doas-keepenv $out/bin
     wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
-      pkgs.lib.makeBinPath [
-        pkgs.coreutils
+      lib.makeBinPath [
+        coreutils
       ]
     }:/run/wrappers/bin/doas"
   '';
