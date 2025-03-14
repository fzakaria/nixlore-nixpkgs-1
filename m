From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:30:18 +0000
Message-ID: <380691.rc1995689719@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1995660455@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1995660455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995689719
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
> @@ -1,59 +1,8 @@
> [...]
> -    ${lib.getExe vimPluginsUpdater} --proc 2 update
> -  '';
> -
> -  meta.mainProgram = "vim-plugins-updater";
> -}
> +writers.writePython3Bin "vim-plugins-updater" {
> +  libraries = [ python3Packages.nixpkgs-updaters-library ];
> +  doCheck = false;

> @khaneliman Does this block this PR? If so maybe an interim solution is needed and/or the follow up PR should be worked on before this is merged?

For me its a big one, https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix . Doesn't seem like they get updated any other time other than when I do these batch updates.
