From: "Alexey Orlenko" <alex@aqrln.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma: fix dangling symlinks
Date: Wed, 12 Feb 2025 23:03:32 +0000
Message-ID: <381587.patch.ecc601b47d5d@nixpkgs.nixlore.dev>
In-Reply-To: <381587@nixpkgs.nixlore.dev>
References: <381587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381587/commits/ecc601b47d5d897433db3c66027dae2c0d52074b
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure we don't leave dangling symlinks in `$out` when building
`prisma`.

1. We remove the original `node_modules` after buliding the packages to
   re-install the runtime dependencies without the dev dependencies. The
   way it was done was incorrect: only the root `node_modules` directory
   was removed but not the nested ones inside the packages. The
   follow-up `pnpm install` command didn't re-create or empty them and
   only created new files within, so we were left with tons of dangling
   symlinks from the first, full, `pnpm install` invocation.

2. `.pnpm/node_modules` inside the root `node_modules` contains symlinks
   to each workspace member package. However, we don't copy every
   package to `$out`, so we need to clean up this directory to remove
   the references to the missing packages.

Fixes: https://github.com/NixOS/nixpkgs/issues/380427
---
 pkgs/by-name/pr/prisma/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
index a1cea0b3c3e8..5240f890a1a7 100644
--- a/pkgs/by-name/pr/prisma/package.nix
+++ b/pkgs/by-name/pr/prisma/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     deps=$(jq -r '[.. | strings | select(startswith("link:../")) | sub("^link:../"; "")] | unique[]' <<< "$deps_json")
 
     # Remove unnecessary external dependencies
-    rm -rf node_modules
+    find . -name node_modules -type d -prune -exec rm -rf {} +
     pnpm install --offline --ignore-scripts --frozen-lockfile --prod
     cp -r node_modules $out/lib/prisma
 
@@ -72,10 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
     for package in cli $deps; do
       filename=$(npm pack --json ./packages/$package | jq -r '.[].filename')
       mkdir -p $out/lib/prisma/packages/$package
-      cp -r packages/$package/node_modules $out/lib/prisma/packages/$package
+      [ -d "packages/$package/node_modules" ] && \
+        cp -r packages/$package/node_modules $out/lib/prisma/packages/$package
       tar xf $filename --strip-components=1 -C $out/lib/prisma/packages/$package
     done
 
+    # Remove dangling symlinks to packages we didn't copy to $out
+    find $out/lib/prisma/node_modules/.pnpm/node_modules -type l -exec test ! -e {} \; -delete
+
     makeWrapper "${lib.getExe nodejs}" "$out/bin/prisma" \
       --add-flags "$out/lib/prisma/packages/cli/build/index.js" \
       --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \
