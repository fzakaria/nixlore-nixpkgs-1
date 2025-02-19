From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.11] Matomo: various fixes
Date: Wed, 19 Feb 2025 18:14:23 +0000
Message-ID: <383445.rc1962161348@nixpkgs.nixlore.dev>
In-Reply-To: <383445.patch.f681e44d3c25@nixpkgs.nixlore.dev>
References: <383445@nixpkgs.nixlore.dev> <383445.patch.f681e44d3c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383445#discussion_r1962161348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
> @@ -105,19 +105,23 @@ let
> [...]
> +              hash="$(${hashCmd} "$f" | cut -d' ' -f1)"
> +              sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
> +            else
> +              echo "INFO(files-to-fix): $f does not exist in this version"
> +            fi
> +          done
> +          popd > /dev/null
> +        '';

Sorry for the big diff, the formatter made me do it :roll_eyes:
