From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Wed, 26 Mar 2025 07:40:50 +0000
Message-ID: <389585.rc2013547366@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc2013339895@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc2013339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2013547366
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
> @@ -8,13 +8,7 @@
> [...]
> -  coreutils,
> -  gnused,
> -  jq,
> -  nix,
> +  vscode-extensions-update-script,
>  }:
>  
>  vscode-utils.buildVscodeMarketplaceExtension rec {

Or we can try a `plugin-versions.json` approach like how [jetbrains does it](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/plugins/plugins.json).

Having one file per extension means there will be a LOT of small files, due to the sheer number of vscode extensions. Updating that one json file will not be a problem, and we would [need to use `jq`](https://github.com/NixOS/nixpkgs/blob/1b4e7aac4b2d23c446b79f24f6cdda368f9de841/pkgs/os-specific/linux/scx/update.sh#L34) instead of `nix-update`.

So we could either update the plugins in one go, or individually.
