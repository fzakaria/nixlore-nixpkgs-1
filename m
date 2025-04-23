From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Wed, 23 Apr 2025 04:10:39 +0000
Message-ID: <377720.rc2055214525@nixpkgs.nixlore.dev>
In-Reply-To: <377720.rc2052298825@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.rc2052298825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2055214525
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "schrieveslaach";
> +    repo = "sonarlint.nvim";
> +    rev = "0b78f1db800f9ba76f81de773ba09ce2222bdcc2";
> +    hash = "sha256-EUwuIFFe4tmw8u6RqEvOLL0Yi8J5cLBQx7ICxnmkT4k=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Looking at the wiki page you linked, it seems you may need to specify `--version=branch` for untagged updates?

> If you want functionality similar to that of `unstableGitUpdater` but with the additional handlers offered by nix-update, use:
> ```nix
> passthru.updateScript = nix-update-script {
>   extraArgs = [ "--version=branch" ];
> };
> ```

Unless the wiki is outdated and nix-update can now infer that you are using branch-based versioning.

EDIT: The wiki lines up with the latest upstream docs:

> This example will fetch the latest github release:
> ```sh
> $ nix-update nixpkgs-review
> ```
>
> It is also possible to specify the version manually
> ```sh
> $ nix-update --version=2.1.1 nixpkgs-review
> ```
> 
> To update an unstable package to the latest commit of the default branch:
> ```sh
> $ nix-update --version=branch nixpkgs-review
> ```
>
> To update an unstable package to the latest commit from a certain branch:
> ```sh
> $ nix-update --version=branch=develop nixpkgs-review
> ```
