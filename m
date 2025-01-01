From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grav: init at 1.7.48 (also add service module)
Date: Wed, 01 Jan 2025 23:04:48 +0000
Message-ID: <361808.rc1900474225@nixpkgs.nixlore.dev>
In-Reply-To: <361808.rc1900111973@nixpkgs.nixlore.dev>
References: <361808@nixpkgs.nixlore.dev> <361808.rc1900111973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361808#discussion_r1900474225
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
> @@ -0,0 +1,330 @@
> [...]
> +            fi
> +            setPermits $systemConfigDir
> +          '';
> +        };
> +      };
> +    };
> +
> +    users.users.grav = {

I attempted to use DynamicUser but, as far as I can tell, it is not possible to do so when using phpfpm. The `user` and `group` options are mandatory for that module: https://github.com/NixOS/nixpkgs/blob/3fc66d5c68370e8d176ff92218b5ded4bccf660d/nixos/modules/services/web-servers/phpfpm/default.nix#L94-L102

Indeed no other module that uses phpfpm makes no use of DynamicUser.

So I think we're stuck with this user for the time being. Perhaps it would be possible to extend the phpfpm module for dynamic users? But I think that goes beyond my feeble knowledge of how PHP-FPM works 🙂
