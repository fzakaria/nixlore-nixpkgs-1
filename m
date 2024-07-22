From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 09:00:54 +0000
Message-ID: <329074.rc1686215640@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686215640
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper "${nodejs}/bin/node" "$out/bin/typescript-language-server" \
>        --add-flags "$out/lib/node_modules/typescript-language-server/lib/cli.mjs"
>  
> +    ${lndir}/bin/lndir ${typescript} $out

> fallbackPath [string] The path to the tsserver.js file or the typescript lib directory to use when tsserver.path is unspecified/invalid and the tsserver isn't available via the current workspace.

https://github.com/typescript-language-server/typescript-language-server/blob/master/docs/configuration.md

fallbackPath seems like the correct solution which also prefers the project specific version.
