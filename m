From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add environmentFile option
Date: Tue, 29 Oct 2024 21:36:48 +0000
Message-ID: <350944.rc1821561743@nixpkgs.nixlore.dev>
In-Reply-To: <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
References: <350944@nixpkgs.nixlore.dev> <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350944#discussion_r1821561743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -228,6 +234,27 @@ in
> [...]
> +          # it should look like a path.
> +          check = it: lib.isString it && lib.types.path.check it;
> +        }
> +      );
> +      default = null;
> +      example = "/run/secrets/paperless";
> +      description = ''
> +        Path of a file with extra environment variables to be loaded from disk. This file is not added to the nix store, so it can be used to pass secrets to paperless. Refer to the [documentation](https://docs.paperless-ngx.com/configuration/) for options.

```suggestion
        Path to a file with extra paperless config options.
        This should not be added to the nix store, to not expose the secrets in it.
        Refer to the `services.paperless.settings` option for more details.
```
