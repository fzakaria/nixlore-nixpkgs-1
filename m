From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 21:36:49 +0000
Message-ID: <263375.rc1372350753@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372195028@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372195028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372350753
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

I thought about this for a bit, and learned about

 - https://github.com/NixOS/nixpkgs/issues/135557
 - https://github.com/NixOS/nixpkgs/pull/186314

I believe a better solution would be a drop-in override:

```nix
services = builtins.listToAttrs
  (user: {
    name = "user@${builtins.toString config.users.users.${user}.uid}";
    value = {
      serviceConfig.Delegate = "yes";
      overrideStrategy = "asDropin";
    };
  })
  cfg.users;
```

I'll make the change now. Happy to have your thoughts again. Thanks!
