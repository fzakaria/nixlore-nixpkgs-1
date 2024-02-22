From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: add shell completions and fix version output
Date: Thu, 22 Feb 2024 20:42:28 +0000
Message-ID: <288146.rc1499911418@nixpkgs.nixlore.dev>
In-Reply-To: <288146.rc1499886269@nixpkgs.nixlore.dev>
References: <288146@nixpkgs.nixlore.dev> <288146.rc1499886269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288146#discussion_r1499911418
X-GitHub-Login: maxbrunet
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

Not sure what "Indir" refers to, would you have a link to a doc or package doing that I could look into, please?
