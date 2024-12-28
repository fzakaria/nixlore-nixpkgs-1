From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caddy: `withPlugins` better error messages for untagged plugins
Date: Sat, 28 Dec 2024 15:19:40 +0000
Message-ID: <368657.rc1898941329@nixpkgs.nixlore.dev>
In-Reply-To: <368657.rc1898842901@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev> <368657.rc1898842901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657#discussion_r1898941329
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -69,8 +98,18 @@ caddy.overrideAttrs (
> [...]
> +          specified=''${plugin#*@}
> +          while read kind module expected; do
> +            [[ "$kind" = "dep" && "$module" = "$base" ]] || continue
> +            echo "Plugin \"$base\" have incorrect tag:"
> +            echo "  specified: \"$base@$specified\""
> +            echo "  got: \"$base@$expected\""
> +          done < <($out/bin/caddy build-info)
> +        done

Added a fall back but I don't think this will ever get triggered unless there's smth wrong with xcaddy
