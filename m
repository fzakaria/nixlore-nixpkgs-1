From: "connorgmeehan" <connorgmeehan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: Fixes missing man pages
Date: Thu, 12 Sep 2024 22:05:16 +0000
Message-ID: <313045.rc1757645478@nixpkgs.nixlore.dev>
In-Reply-To: <313045.rc1612961342@nixpkgs.nixlore.dev>
References: <313045@nixpkgs.nixlore.dev> <313045.rc1612961342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313045#discussion_r1757645478
X-GitHub-Login: connorgmeehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
> @@ -24,6 +24,9 @@ stdenvNoCC.mkDerivation rec {
>      install -m0644 zinit{,-side,-install,-autoload}.zsh "$outdir"
>      install -m0755 share/git-process-output.zsh "$outdir"
>  
> +    mkdir "$outdir/doc"
> +    install -m0644 doc/zinit.1 "$outdir/doc/zinit.1"

I had to update it to `installManPage` [docs](https://nixos.org/manual/nixpkgs/stable/#installshellfiles) but this is done :)
