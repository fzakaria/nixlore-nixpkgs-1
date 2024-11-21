From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 21:36:28 +0000
Message-ID: <357830.rc1852939018@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852939018
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart =
> +          let
> +            args = lib.cli.toGNUCommandLineShell { } {
> +              config = "/etc/omnom/config.yml";
> +              d = cfg.debug;
> +            };

This feels overkill. Why not just `--config /etc/omnom/config.yml ${lib.optionalString cfg.debug "-d"}`?
