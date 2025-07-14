From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Mon, 14 Jul 2025 17:34:13 +0000
Message-ID: <422975.rc2205459681@nixpkgs.nixlore.dev>
In-Reply-To: <422975.rc2204697090@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev> <422975.rc2204697090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2205459681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -108,6 +118,23 @@ in
>                jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
>              done
>  
> +            # Ensure consistent permissions
> +            # NOTE: For reasons not yet fully understood, pnpm might create files with
> +            # inconsistent permissions, for example inside the ubuntu-24.04
> +            # github actions runner.

Yep, when we tried it with nix-quick-install we also got the issue. cachix/install-nix works. I think the major difference is the sandbox.
