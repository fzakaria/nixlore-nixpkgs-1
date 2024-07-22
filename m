From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 09:44:10 +0000
Message-ID: <329074.rc1686277624@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686277624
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

I uhhhh I'm kinda a noob and every time I look at a git patch diff like this I get kinda confused.

I see youre adding a patch file in that, but I dont know where the patch file is. Its not in nixpkgs already I dont think, is it the whole block you put there? Every time patch files enter into things I get lost.

```nix
  patches = [
    (substituteAll {
      src = ./default-fallbackTsserverPath.diff;
      typescript = "${typescript}/lib/node_modules/typescript/lib/tsserver.js";
    })
  ];
  ```
  
  I can see that this is meant to get added to the file I changed below src instead of what I put into the installPhase
  
  But I dont see the .diff file it references in src and I dont know what to put there.
  
  Anyone willing to explain to me like Im 5? If not thats ok, id like to improve but Id also like to respect peoples time, but that means its all on you from here because im lost XD
