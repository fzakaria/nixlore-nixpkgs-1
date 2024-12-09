From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 07:08:40 +0000
Message-ID: <347797.rc1875470931@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1875470931
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +          type = types.str;
> +          default = name;
> +          description = ''
> +            Name is used as a suffix for the service name.
> +            By default it takes the value you use for `<instance>` in:
> +            {option}`services.vpp.instances.<instance>`
> +          '';
> +        };

You might be able to streamline this description by utilizing `defaultText`, but I'm not sure what the correct way to write the default text would be - something like `config.services.vpp.instances.<name>` or `${name} ` comes to mind
