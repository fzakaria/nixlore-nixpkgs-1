From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sun, 16 Mar 2025 11:31:27 +0000
Message-ID: <386167.rc1997565338@nixpkgs.nixlore.dev>
In-Reply-To: <386167.rc1997270601@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.rc1997270601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1997565338
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -7,14 +7,24 @@
> [...]
>    pkg = cfg.package;
> +  stateDir = "/var/lib/tandoor-recipes";
> +  mediaRoot =
> +    if lib.versionAtLeast config.system.stateVersion "25.05" then
> +      "${stateDir}/media"
> +    else
> +      lib.warn ''
> +        Starting at NixOS 25.05 the default MEDIA_ROOT will be set to

Thanks for the review! Good point. It is possible to opt in by setting `MEDIA_ROOT` via the `extraConfig` option. This would override the default value in a pretty simple way. Wouldn't this be enough already? 

We could extend the option description a bit to make it clear that `MEDIA_ROOT` is set by default and that it can be overridden. Additionally, we could make the warning also disappear if `MEDIA_ROOT` is already set in `extraConfig`.
