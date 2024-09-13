From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-tools: init at 1.0.20240213
Date: Fri, 13 Sep 2024 08:03:15 +0000
Message-ID: <331582.rc1758384229@nixpkgs.nixlore.dev>
In-Reply-To: <331582.rc1757534579@nixpkgs.nixlore.dev>
References: <331582@nixpkgs.nixlore.dev> <331582.rc1757534579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331582#discussion_r1758384229
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amneziawg-tools/package.nix b/pkgs/by-name/am/amneziawg-tools/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +        # Which firewall and resolvconf implementations to use should be determined by the
> +        # environment, we provide the "default" ones as fallback.
> +        wrapProgram $f \
> +          --prefix PATH : ${
> +            lib.makeBinPath [
> +              procps
> +              iproute2
> +            ]

I checked awg-quick@name service, it doen't work, like the wg-quick@name. In [wg-quick module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wg-quick.nix) some tools, like `config.networking.firewall.package` are added to service path. I think the best solution is to update wireguard modules and add something like `type = wireguard | amneziawg` option.
