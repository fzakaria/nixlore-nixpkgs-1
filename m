From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 17 Mar 2025 12:26:02 +0000
Message-ID: <386167.rc1998622253@nixpkgs.nixlore.dev>
In-Reply-To: <386167.rc1997270601@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.rc1997270601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1998622253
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

The `extraConfig` documentation is now expanded a bit. The warning also is not shown anymore if `MEDIA_ROOT` is set through `extraConfig`. The setup where `MEDIA_ROOT` overrides the default is also added as a test case.
