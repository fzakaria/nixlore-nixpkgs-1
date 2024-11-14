From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 19:45:33 +0000
Message-ID: <347776.rc1842802974@nixpkgs.nixlore.dev>
In-Reply-To: <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842802974
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,99 @@
> [...]
> +            pyt:
> +            if builtins.isString pyt then
> +              pyt
> +            else if builtins.isFunction pyt then
> +              "${(python311.withPackages pyt)}/lib/python3.11/site-packages"
> +            else
> +              throw "Expected string or function as python paths for freecad"
> +          ) pythons;

Pull this out of nested `let .. in`?
