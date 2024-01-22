From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Mon, 22 Jan 2024 05:01:34 +0000
Message-ID: <278526.rc1461353430@nixpkgs.nixlore.dev>
In-Reply-To: <278526.patch.c6ae76029139@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.patch.c6ae76029139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1461353430
X-GitHub-Login: h7x4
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

What's going on here? Does it expect read and write config in `libexec`?

In that case, I think it would warrant patching the package. Packages are supposed to be usable outside of nixos as well, and I wouldn't really consider packages that requires bindmounts into the nix store to be in a working condition.
