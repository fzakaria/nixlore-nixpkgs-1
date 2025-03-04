From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 04 Mar 2025 16:36:51 +0000
Message-ID: <383042.rc1979821490@nixpkgs.nixlore.dev>
In-Reply-To: <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1979821490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postInstall = ''
> +    set -euo pipefail
> +
> +    # Provide a symlink from `agenix` to `ragenix` for compat
> +    ln -sr "$out/bin/ragenix" "$out/bin/agenix"
> +
> +    # Stdout of build.rs
> +    buildOut=$(grep -m 1 -Rl 'RAGENIX_COMPLETIONS_BASH=/' target/ | head -n 1)

Can't we use wildcards to ignore certain directories exact names?
