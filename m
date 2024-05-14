From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix tailscale ssh
Date: Tue, 14 May 2024 05:02:33 +0000
Message-ID: <311176.rc1599382630@nixpkgs.nixlore.dev>
In-Reply-To: <311176.patch.d2eeeb450a8d@nixpkgs.nixlore.dev>
References: <311176@nixpkgs.nixlore.dev> <311176.patch.d2eeeb450a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311176#discussion_r1599382630
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -24,6 +25,16 @@ buildGoModule {
>      rev = "v${version}";
>      hash = "sha256-1Yt8W/UanAghaElGiD+z7BKeV/Ge+OElA+B9yBnu3vw=";
>    };
> +
> +  patches = [
> +    # Fix "tailscale ssh" when built with ts_include_cli tag
> +    # https://github.com/tailscale/tailscale/pull/12109

I was wondering if we should wait for the review in the upstream and then include this patch :)
