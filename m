From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:53:46 +0000
Message-ID: <263188.rc1370799087@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370757267@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370757267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370799087
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to install a user service for Livebook.  Unless
> +        `enableUserService` is also set, users will have to manually activate
> +        the service with `systemctl --user enable livebook`.
> +      '';
> +    };

Right! And the thing both of these services have in common is the fact that they are user services. I guess this makes sense only for user services?

On a multi user system, it might be bad to force the service onto every single person by default. But at the same time, I think there are so few multiuser nixos systems that are going to enable this particular service, that it's not be worth worrying about.

If anyone comments on this saying otherwise, I'll be happy to think it over :)
