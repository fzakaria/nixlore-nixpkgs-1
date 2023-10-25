From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:43:15 +0000
Message-ID: <263375.rc1372250240@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372195028@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372195028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372250240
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

Right, so if I understood this correctly, it has do to with the security implications of letting any user access `CAP_SYS_RAWIO`?

I guess there's a tough choice to make between choosing users individually while lacking mutable user support and generating individual user specific services, versus saying it's a global thing with easier config and to ask people please not to enable it if they are worried about abuse.

Alternatively, it might be possible to implement both, and switch between them using an option. I'm fine with any of these options to be honest, so I think I'll just let this be for now and wait for more opinions.
