From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 04:23:24 +0000
Message-ID: <418337.rc2184306555@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2183953995@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2183953995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2184306555
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -75,24 +92,46 @@ buildGoModule rec {
> [...]
> +
> +      # Disable linter. It finds a lot of proposed substitutions and fails.
> +      export DISABLE_ESLINT_PLUGIN=true
> +      export CI=false
> +      yarn build
> +
> +      runHook postBuild
> +    '';

Applied
