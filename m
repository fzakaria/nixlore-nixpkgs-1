From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.url-open: init at 2024-02-03
Date: Mon, 15 Jul 2024 09:10:46 +0000
Message-ID: <327083.rc1677525120@nixpkgs.nixlore.dev>
In-Reply-To: <327083.rc1677459380@nixpkgs.nixlore.dev>
References: <327083@nixpkgs.nixlore.dev> <327083.rc1677459380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327083#discussion_r1677525120
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -226,18 +226,18 @@ Some plugins require overrides in order to function properly. Overrides are plac
> [...]
>  
>  ## Updating plugins in nixpkgs {#updating-plugins-in-nixpkgs}
>  
>  Run the update script with a GitHub API token that has at least `public_repo` access. Running the script without the token is likely to result in rate-limiting (429 errors). For steps on creating an API token, please refer to [GitHub's token documentation](https://docs.github.com/en/free-pro-team@latest/github/authenticating-to-github/creating-a-personal-access-token).
>  
>  ```sh
> -GITHUB_API_TOKEN=my_token ./pkgs/applications/editors/vim/plugins/update.py
> +GITHUB_API_TOKEN=my_token nix-shell -p vimPluginsUpdater --run vim-plugins-updater

Done.

I kept a reference for the `GITHUB_API_TOKEN` as comment because I think this is useful (for example, I prefer setting the environment variable since this doesn't leak my secrets in my shell history).
