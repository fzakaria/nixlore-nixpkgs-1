From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 10:46:11 +0000
Message-ID: <329074.rc1686351556@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686351556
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

So, unfortunately, thats all I already understood. I understand "what" is happening, but none of the "how". I guess my question is, did he include the patch file in this comment?

So is this part what goes in ./default-fallbackTsserverPath.diff ? or is the contents of default-fallbackTsserverPath.diff not included in the message?

My gut tells me if any part of the block above is the .diff file that needs to be added, its this part, but I also am not sure.
```
diff --git a/pkgs/by-name/ty/typescript-language-server/default-fallbackTsserverPath.diff b/pkgs/by-name/ty/typescript-language-server/default-fallbackTsserv
erPath.diffde 100644
index 000000000000..71cdaf05096a
--- /dev/null
+++ b/pkgs/by-name/ty/typescript-language-server/default-fallbackTsserverPath.diff
@@ -0,0 +1,15 @@
+diff --git a/src/lsp-server.ts b/src/lsp-server.ts
+index ef5907d..9494430 100644
+--- a/src/lsp-server.ts
++++ b/src/lsp-server.ts
+@@ -323,6 +323,10 @@ export class LspServer {
+             }
+         }
+
++        if (!fallbackTsserverPath) {
++            fallbackTsserverPath = "@typescript@";
++        }
++
+         const fallbackVersionProvider = new TypeScriptVersionProvider(fallbackTsserverPath, this.logger);
+         const fallbackSettingVersion = fallbackVersionProvider.getUserSettingVersion();
+         if (fallbackSettingVersion) {
```

Or is it the whole block from his comment? If its the whole block, why is the patch file also changing nix code when Im adding it via nix to begin with


I think Im going to just have to do some more googling about patch files probabably so that this gets less confusing because ive run into them like 2-3 times now and just gotten totally thrown.
