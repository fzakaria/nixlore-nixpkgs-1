From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix tailscale ssh
Date: Tue, 14 May 2024 12:28:00 +0000
Message-ID: <311176.rc1599941459@nixpkgs.nixlore.dev>
In-Reply-To: <311176.rc1599382630@nixpkgs.nixlore.dev>
References: <311176@nixpkgs.nixlore.dev> <311176.rc1599382630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311176#discussion_r1599941459
X-GitHub-Login: SuperSandro2000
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

This is a none security relevant change and we understand the underlying issue pretty well, so we don't necessarily need the upstream review.
