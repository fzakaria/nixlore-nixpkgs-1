From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Wed, 05 Feb 2025 19:26:37 +0000
Message-ID: <376418.rc1943552035@nixpkgs.nixlore.dev>
In-Reply-To: <376418.rc1938563205@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.rc1938563205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1943552035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
> @@ -7,12 +7,30 @@
> [...]
>  
>    cfg = config.services.hylafax;
>    mapModems = lib.forEach (lib.attrValues cfg.modems);
>  
> +  mkSpoolCmd =
> +    prefix: program: posArg: options:
> +    let
> +      start = "${prefix}${pkgs.hylafaxplus}/spool/bin/${program}";

I think the opinion about that has changed a lot since 2018. I think generally almost every module now has a package option which is often useful for various things like pinning older versions, applying patches or applying pre compression to static assets.
