From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: add shell completions and fix version output
Date: Thu, 22 Feb 2024 23:05:01 +0000
Message-ID: <288146.rc1500047163@nixpkgs.nixlore.dev>
In-Reply-To: <288146.rc1499886269@nixpkgs.nixlore.dev>
References: <288146@nixpkgs.nixlore.dev> <288146.rc1499886269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288146#discussion_r1500047163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/regclient/default.nix b/pkgs/development/tools/regclient/default.nix
> @@ -20,22 +27,56 @@ buildGoModule rec {
> [...]
> +        mkdir -p $out/share/zsh/site-functions
> +        mkdir -p $out/share/fish/vendor_completions.d
> +        mkdir -p $out/share/bash-completion/completions
> +        ln -s $bin/share/zsh/site-functions/_${bin} $out/share/zsh/site-functions
> +        ln -s $bin/share/fish/vendor_completions.d/${bin}.fish $out/share/fish/vendor_completions.d
> +        ln -s $bin/share/bash-completion/completions/${bin}.bash $out/share/bash-completion/completions
> +
> +        unset bin outputBin

lndir is a command provided by xorg.lndir which copies a directory into a symlink tree. see maybe as an example https://github.com/NixOS/nixpkgs/blob/2c6e758797682f0915ec290b86a7787f0faa8918/pkgs/applications/editors/neovim/wrapper.nix#L166
