From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ooklaserver: init module
Date: Wed, 02 Oct 2024 19:51:48 +0000
Message-ID: <345917.rc1785146430@nixpkgs.nixlore.dev>
In-Reply-To: <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
References: <345917@nixpkgs.nixlore.dev> <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345917#discussion_r1785146430
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ooklaserver.nix b/nixos/modules/services/misc/ooklaserver.nix
> @@ -0,0 +1,201 @@
> [...]
> +          At least services.ooklaserver.domain has to be specified.
> +        '';
> +      }
> +    ];
> +    security.acme.certs.${cfg.domain} = {
> +      reloadServices = [ "ooklaserver.service" ];
> +      webroot = "/var/lib/acme/acme-challenge";
> +    };

How does this interact with the service? I suspect that this might not work, unless there is another web server running.

I also suggest to make this dependent on another configuration option. I have seen a few other modules use `useACMEHost` for this.
