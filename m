From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Mon, 10 Jun 2024 08:31:44 +0000
Message-ID: <309156.rc1632829063@nixpkgs.nixlore.dev>
In-Reply-To: <309156.rc1632799811@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.rc1632799811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632829063
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,295 @@
> [...]
> +                type = lib.types.str;
> +                default = "";
> +                description = ''
> +                  Unix socket file permission, set to the appropriate permissions
> +                '';
> +              };
> +            };
> +            temp_dir = lib.mkOption {

I would prefer to not specify that and let systemd provide you the path (`%T`), see: https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html
