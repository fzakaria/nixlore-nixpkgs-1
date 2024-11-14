From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 19:44:45 +0000
Message-ID: <347776.rc1842802118@nixpkgs.nixlore.dev>
In-Reply-To: <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842802118
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,99 @@
> [...]
> +                dst="$HOME/.config/FreeCAD/${typ}.cfg"
> +                if [ ! -f "$dst" ]; then
> +                  mkdir -p "$(dirname "$dst")"
> +                  cp --no-preserve=mode,ownership '${val}' "$dst"
> +                fi
> +              '';
> +            in
> +            lib.optionalString (val != null) "--run ${installer}";

Pull this out of nested `let .. in`?
