From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Thu, 30 Jan 2025 19:58:01 +0000
Message-ID: <376285.c2625448872@nixpkgs.nixlore.dev>
In-Reply-To: <376285@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#issuecomment-2625448872
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emerson-matos here's the fix for this problem:

```diff
diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
index 0854600a85b6..a1cea0b3c3e8 100644
--- a/pkgs/by-name/pr/prisma/package.nix
+++ b/pkgs/by-name/pr/prisma/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Remove unnecessary external dependencies
     rm -rf node_modules
-    pnpm install --offline --ignore-scripts --frozen-lockfile --prod --filter ./packages/cli
+    pnpm install --offline --ignore-scripts --frozen-lockfile --prod
     cp -r node_modules $out/lib/prisma
 
     # Only install cli and its workspace dependencies
```
