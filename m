From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-language-server: only deploy prod dependencies
Date: Fri, 18 Oct 2024 23:49:31 +0000
Message-ID: <349662.patch.611e7e17526e@nixpkgs.nixlore.dev>
In-Reply-To: <349662@nixpkgs.nixlore.dev>
References: <349662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349662/commits/611e7e17526ecca08b84c8d16486113eced8275a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-language-server/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 4b045a8fde43..2778d255cecb 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -45,13 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm --offline \
       --frozen-lockfile --ignore-script \
       --filter=bash-language-server \
-      deploy $out/lib/bash-language-server
-    # Cleanup directory a bit, to save space, and make fixup phase a bit faster
-    rm -r $out/lib/bash-language-server/src
-    find $out/lib/bash-language-server -name '*.ts' -delete
-    rm -r \
-      $out/lib/bash-language-server/node_modules/.bin \
-      $out/lib/bash-language-server/node_modules/*/bin
+      deploy --prod $out/lib/bash-language-server
 
     # Create the executable, based upon what happens in npmHooks.npmInstallHook
     makeWrapper ${lib.getExe nodejs} $out/bin/bash-language-server \
