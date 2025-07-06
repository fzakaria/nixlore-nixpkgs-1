From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Sun, 06 Jul 2025 23:54:02 +0000
Message-ID: <418337.rc2188744293@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2188489645@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2188489645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2188744293
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -75,24 +94,59 @@ buildGoModule rec {
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r build/* $out/
> +    '';
>    };
> -  outputs = [

Removed `outputsToInstall`.
