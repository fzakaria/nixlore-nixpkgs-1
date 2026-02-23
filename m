From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 23 Feb 2026 01:21:20 +0000
Message-ID: <376299.rc2838759754@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2838503397@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2838503397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838759754
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +            args.buildPhase or ''
> +              runHook preBuild
> +
> +
> +              export HOME=$(mktemp -d)
> +              export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +
> +              ${preInstall}

Idk why this happened in the first place the docs clearly stated preBunInstall.
