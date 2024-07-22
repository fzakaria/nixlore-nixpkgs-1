From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 11:41:19 +0000
Message-ID: <329074.rc1686412171@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686412171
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

and substituteAll just looks for stuff named with the thing in the set between @@ signs and replaces it im 99% sure so I get that part too. Very cool. Very pleased because this is not the first time ive seen a diff like that and had no idea what was going on, but I get it now, and that makes me happy.

Its also a cool new tool that I can use myself now that could come in very handy. If I had known how to do this before i mighta even done this myself XD
