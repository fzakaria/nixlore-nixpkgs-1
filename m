From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Fri, 28 Feb 2025 16:50:16 +0000
Message-ID: <367496.rc1975723038@nixpkgs.nixlore.dev>
In-Reply-To: <367496.rc1975179766@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.rc1975179766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1975723038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -32,11 +32,22 @@ let
> [...]
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
> +        else
> +          ">&2 echo 'Aborting, paperless-manage must be run as user `${cfg.user}`!'; exit 2"
> +      }
> +    fi
> +    $sudo ${lib.getExe cfg.package} "$@"

#385841
