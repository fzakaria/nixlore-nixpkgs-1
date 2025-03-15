From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 15 Mar 2025 19:56:02 +0000
Message-ID: <386167.rc1997270601@nixpkgs.nixlore.dev>
In-Reply-To: <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1997270601
X-GitHub-Login: Scrumplex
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

I do think it's a good idea to keep this behind a state version. But I think we should offer an easy way to opt into a fix of this issue, without bumping stateVersion.

Perhaps we could expose an option to configure `mediaRoot` where the default is `stateDir` for old state versions and `stateDir/media` for 25.05 and later.
