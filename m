From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: init at 0.10.2
Date: Wed, 07 Feb 2024 07:59:55 +0000
Message-ID: <273639.rc1481030991@nixpkgs.nixlore.dev>
In-Reply-To: <273639.rc1481018182@nixpkgs.nixlore.dev>
References: <273639@nixpkgs.nixlore.dev> <273639.rc1481018182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273639#discussion_r1481030991
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -0,0 +1,91 @@
> [...]
> +            HBOX_STORAGE_DATA = "/var/lib/homebox";
> +            HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/homebox.db?_fk=1";
> +          }
> +        '';
> +      description = lib.mdDoc "homebox config environment variables, for other options read the [documentation](https://hay-kot.github.io/homebox/quick-start/#env-variables-configuration)";
> +    };
> +    environmentFiles = lib.mkOption {
> +      type = with lib.types; listOf path;

would still prefer use of `inherits` on `(lib.types)` personally given its used elsewhere as well but fair enough.
