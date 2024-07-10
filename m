From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: add installation of doc files
Date: Wed, 10 Jul 2024 13:43:55 +0000
Message-ID: <278384.rc1672296265@nixpkgs.nixlore.dev>
In-Reply-To: <278384.patch.4236969a5f4d@nixpkgs.nixlore.dev>
References: <278384@nixpkgs.nixlore.dev> <278384.patch.4236969a5f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278384#discussion_r1672296265
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
> @@ -23,6 +23,8 @@ stdenvNoCC.mkDerivation rec {
>      # Installing backward compatibility layer
>      install -m0644 zinit{,-side,-install,-autoload}.zsh "$outdir"
>      install -m0755 share/git-process-output.zsh "$outdir"
> +    mkdir -p "$outdir/doc"
> +    install -m0644 doc/zinit.1 "$outdir/doc/zinit.1"

Prettier to use `installManPage` in `postInstall`.
