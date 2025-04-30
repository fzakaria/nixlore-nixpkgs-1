From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Wed, 30 Apr 2025 17:16:29 +0000
Message-ID: <390952.rc2069137594@nixpkgs.nixlore.dev>
In-Reply-To: <390952.rc2061542777@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.rc2061542777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2069137594
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1006,6 +1033,8 @@ let
>        map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
>      else if cfg._type or "" == "override" then
>        map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
> +    # else if cfg._type or "" == "definition" then
> +    #   map (mapAttrs (n: v: mkDefinition v)) (pushDownProperties cfg.content)

Got removed due to rebasing, we resolved this in the mkDefinition PR.
