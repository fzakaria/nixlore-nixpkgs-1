From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:11:01 +0000
Message-ID: <310088.rc1628209926@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628209926
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc.nix b/nixos/modules/virtualisation/lxc.nix
> @@ -23,6 +23,15 @@ in
> [...]
> +    unpriv =
> +      lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +            Enables the option to have unprivileged container.
> +          '';
> +      };

```suggestion
   unprivilegedContainers = lib.mkEnableOption "support for unprivileged users to launch containers";
```

and update all references.
