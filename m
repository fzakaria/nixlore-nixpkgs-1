From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 10 Sep 2024 20:44:43 +0000
Message-ID: <325037.rc1752698399@nixpkgs.nixlore.dev>
In-Reply-To: <325037.r2293734125@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.r2293734125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1752698399
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -24,6 +24,11 @@ buildGoModule rec {
>    postInstall = ''
>      mv $out/bin/miniflux.app $out/bin/miniflux
>      installManPage miniflux.1
> +
> +    # Upstream vendors a Systemd service.
> +    # Ship it with the package, for `systemd.packages`
> +    mkdir -p $out/lib/systemd/system
> +    cp packaging/systemd/miniflux.service $out/lib/systemd/system/miniflux.service

nit

```suggestion
    install -Dm444 packaging/systemd/miniflux.service -t $out/lib/systemd/system
```
