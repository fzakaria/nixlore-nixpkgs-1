From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 26 Apr 2025 01:06:55 +0000
Message-ID: <401798.rc2061089796@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2061089796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 8000;
> +      description = ''
> +        Port used by gunicorn to listen to.
> +      '';
> +    };

Can we make UNIX domain socket listener a first class citizen? You would just need to pass `unix:/run/lasuite-docs/foo.sock` instead of address/port. I would therefore recommend merging these options into one, defaulting to the unix socket and giving ip:port as an example instead.

> -b BIND, --bind=BIND - Specify a server socket to bind. Server sockets can be any of $(HOST), $(HOST):$(PORT), fd://$(FD), or unix:$(PATH). An IP is a valid $(HOST).

https://docs.gunicorn.org/en/stable/run.html#commonly-used-arguments
