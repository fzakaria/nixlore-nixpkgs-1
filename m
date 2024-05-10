From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Fri, 10 May 2024 18:42:07 +0000
Message-ID: <263375.rc1597095007@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372195028@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372195028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1597095007
X-GitHub-Login: lorenzleutgeb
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

Please check the changes and reply. Otherwise, since this has been stalling for 6 months, I'll just mark it as resolved to unblock the PR.
