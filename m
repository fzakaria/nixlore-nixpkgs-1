From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zinit: refactor and modernize; fix {manpage,_zinit} not found;
Date: Sun, 08 Dec 2024 11:50:14 +0000
Message-ID: <358234.rc1874772231@nixpkgs.nixlore.dev>
In-Reply-To: <358234.rc1874771408@nixpkgs.nixlore.dev>
References: <358234@nixpkgs.nixlore.dev> <358234.rc1874771408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358234#discussion_r1874772231
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -1,48 +1,70 @@
> [...]
> +    # Autocompletion
>      installShellCompletion --zsh _zinit
>  
> -    #TODO:Zplugin-module files
> -    # find zmodules/ -type d -exec install -dm 755 "{}" "$outdir/{}" \;
> -    # find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;
> +    # Manpage
> +    mkdir -p ${placeholder "man"}/share/man/man{1..9}

https://github.com/zdharma-continuum/zinit/blob/c3469496455ea8b8ba184426c558e54817825bef/zinit.zsh#L1320

To prevent Zinit from trying to create directories in the read-only `/nix/store` path.

(Creating just `man9` is enough to stop this behavior, but `man{1..9}` is created to follow the standards more closely.)
