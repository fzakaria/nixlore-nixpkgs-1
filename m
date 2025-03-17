From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 15:42:27 +0000
Message-ID: <374647.rc1999060296@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999060296
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  };
> +  pnpmRoot = "apps/web/assets";
> +
> +  preBuild = ''
> +    cat >> config/config.exs <<EOF
> +    config :tailwind, path: "${lib.getExe tailwindcss_3}"
> +    config :esbuild, path: "${lib.getExe esbuild}"
> +    EOF

Interesting, I never thought of injecting these into the config, I've just linked them into place.
