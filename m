From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 16:57:25 +0000
Message-ID: <278526.rc1480246419@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1461353430@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1461353430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480246419
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,64 @@
> [...]
> +      environment.PORT = toString cfg.port;
> +      serviceConfig = {
> +        Type = "exec";
> +        StateDirectory = "overseerr";
> +        WorkingDirectory = "${pkgs.overseerr}/libexec/overseerr/deps/overseerr";
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.overseerr}/bin/overseerr";
> +        BindPaths = [ "/var/lib/overseerr/:${pkgs.overseerr}/libexec/overseerr/deps/overseerr/config/" ];

It's been a while and I don't remember it that well, but I think it does require writing to that dir, yes.

It seems like we can set a `CONFIG_DIRECTORY` environment variable... what's the recommended thing to do here? Ask the user where to put it?
