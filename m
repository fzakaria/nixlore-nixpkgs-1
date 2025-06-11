From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.6
Date: Wed, 11 Jun 2025 03:33:00 +0000
Message-ID: <388207.rc2139125749@nixpkgs.nixlore.dev>
In-Reply-To: <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
References: <388207@nixpkgs.nixlore.dev> <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388207#discussion_r2139125749
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # Will otherwise panic if it can't open $HOME/.cache/neonmodem.log
> +    # Upstream issue: https://github.com/mrusme/neonmodem/issues/53
> +    export XDG_CACHE_HOME="$(mktemp -d)"

This doesn't work for darwin. Investigating solution
