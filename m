From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 11:17:07 +0000
Message-ID: <329074.rc1686385260@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686385260
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper "${nodejs}/bin/node" "$out/bin/typescript-language-server" \
>        --add-flags "$out/lib/node_modules/typescript-language-server/lib/cli.mjs"
>  
> +    ${lndir}/bin/lndir ${typescript} $out

```
diff --git a/src/lsp-server.ts b/src/lsp-server.ts
index ef5907d..9494430 100644
--- a/src/lsp-server.ts
+++ b/src/lsp-server.ts
@@ -323,6 +323,10 @@ export class LspServer {
             }
         }

+        if (!fallbackTsserverPath) {
+            fallbackTsserverPath = "@typescript@";
+        }
+
         const fallbackVersionProvider = new TypeScriptVersionProvider(fallbackTsserverPath, this.logger);
         const fallbackSettingVersion = fallbackVersionProvider.getUserSettingVersion();
         if (fallbackSettingVersion) {
```

Wait, this is the patch file in its final form isnt it.

I think I see whats going on. This is it right?
