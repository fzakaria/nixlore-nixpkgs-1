From: "PierreBorine" <PierreBorine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.restore: remove as deprecated
Date: Thu, 10 Dec 2026 13:01:33 +0000
Message-ID: <600115.rc4872692824@nixpkgs.nixlore.dev>
In-Reply-To: <600115.rc4869138891@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev> <600115.rc4869138891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115#discussion_r4872692824
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210130133.p5m5-XuEeffGzq7THAtIikPJIPZjJsnIWJKzXM-zjOA@z>

> diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
> @@ -72,12 +75,22 @@ let
> [...]
> +  (extends plugins)
> +  (extends aliases)
> +  (extends (_: _: { inherit mkYaziPlugin; }))
> +  lib.makeExtensible
>  ]
> -// {
> -  inherit mkYaziPlugin;
> -}

If you are speaking specifically about removed lines 81-83, I simply moved `mkYaziPlugin` in a `lib.extend` call above.
I mostly copied the way this is done [for `vimPlugins`](https://github.com/NixOS/nixpkgs/blob/be41b93d86e8deb0bc0b25aa0756eb40eb143add/pkgs/applications/editors/vim/plugins/default.nix#L67-L76).
