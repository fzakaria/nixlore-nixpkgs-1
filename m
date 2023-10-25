From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:50:27 +0000
Message-ID: <263375.rc1372256989@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372195028@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372195028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372256989
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,59 @@
> [...]
> +      # See <https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#setting-up-cgroups>.
> +      services = builtins.listToAttrs
> +        (user: {
> +          name = "user@${builtins.toString config.users.users.${user}.uid}";
> +          value.serviceConfig.Delegate = "yes";
> +        })
> +        cfg.users;
> +    };

Another, somewhat jank way of solving this might be to add some sort of preExec script to a global user service, check that you are part of a certain group, or else just shut down the unit. I'm not sure if it would be possible to hack your way around using systemd overrides.
