From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 04 Aug 2025 05:48:31 +0000
Message-ID: <380691.rc2250465423@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1995660455@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1995660455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2250465423
X-GitHub-Login: PerchunPak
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

It would be, but it is not really necessary when we can just rerun the script, and it will trigger every single line of code

The underlying nupd library has extensive testing
