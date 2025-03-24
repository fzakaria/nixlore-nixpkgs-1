From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 24 Mar 2025 03:43:46 +0000
Message-ID: <355716.rc2009414338@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2009246909@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2009246909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009414338
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +                description = ''
> +                  Unix socket file permission, set to the appropriate permissions.
> +                '';
> +              };
> +            };
> +            temp_dir = lib.mkOption {
> +              type = lib.types.str;
> +              default = "/tmp";

Yes, we should enforce this value because of the use of the `PrivateTmp` option.
