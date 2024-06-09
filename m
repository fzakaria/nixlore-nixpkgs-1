From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 22:44:24 +0000
Message-ID: <311811.rc1632407086@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632407086
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> -    ${lore.callback lore drv overrides}
> +    ${lore.callback lore drv}
> +    '' +
> +    # append lore from package's $out and drv.binlore (last entry wins)
> +    ''
> +    for lore_type in ${builtins.toString lore.types}; do
> +      if [[ -f "${drv}/nix-support/$lore_type" ]]; then
> +        cat "${drv}/nix-support/$lore_type" >> "$out/$lore_type"

Having two different directory paths is weird. Would it be feasible to standardize on e.g. `lib/binlore/$lore_type`?
