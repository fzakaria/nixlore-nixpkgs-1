From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] bash-language-server: only deploy prod dependencies
Date: Tue, 06 Aug 2024 07:04:37 +0000
Message-ID: <332648.patch.611e7e17526e@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648/commits/611e7e17526ecca08b84c8d16486113eced8275a
X-GitHub-Login: hzeller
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
