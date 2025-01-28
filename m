From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Tue, 28 Jan 2025 16:34:58 +0000
Message-ID: <367496.rc1932503755@nixpkgs.nixlore.dev>
In-Reply-To: <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1932503755
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -32,11 +32,22 @@ let
> [...]
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} -E'"
> +        else
> +          ">&2 echo 'Aborting, paperless-manage must be run as user `${cfg.user}`!'; exit 2"
> +      }
> +    fi
> +    $sudo ${cfg.package}/bin/paperless-ngx "$@"

```suggestion
    $sudo ${lib.getExe cfg.package} "$@"
```
