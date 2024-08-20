From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init Modular Portable Service Layer, proof of concept
Date: Tue, 20 Aug 2024 12:12:33 +0000
Message-ID: <267111.rc1723206521@nixpkgs.nixlore.dev>
In-Reply-To: <267111.patch.85b69f3f567d@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev> <267111.patch.85b69f3f567d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111#discussion_r1723206521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/abstract/instance/generic.nix b/nixos/modules/services/abstract/instance/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +        type = types.listOf pathOrStr;
> +        description = ''
> +          Arguments to pass to the {option}`daemon.process`.
> +        '';
> +        default = config.args;
> +        defaultText = literalExpression "config.args";
> +      };
> +    };

I think allowing programs to daemonize themselves will be a trap for this. Foremost new programs don't implement this anymore and a generally discouraged to do so. Old programs implement this in completely varying degrees ranging from full signal handling, creating pid files and being their own process manager to basically doing `program &` and running or anything in between. Also sometimes config options are involved.

IMO we should only take foreground programs and let the service manager handle all of the "daemon" parts. If the service manager doesn't support this, then IMO it is unsuitable.
