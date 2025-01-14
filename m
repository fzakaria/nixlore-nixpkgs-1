From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lanzaboote-tool: use tag in src, do not reference src, remove with lib in meta, add update script, 0.3.0 -> 0.4.1
Date: Tue, 14 Jan 2025 20:53:42 +0000
Message-ID: <368246.rc1915586164@nixpkgs.nixlore.dev>
In-Reply-To: <368246.rc1915576857@nixpkgs.nixlore.dev>
References: <368246@nixpkgs.nixlore.dev> <368246.rc1915576857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368246#discussion_r1915586164
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
> @@ -31,6 +31,9 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    postInstall = ''
> +    if [[ -f $out/bin/lzbt-systemd ]]; then
> +      mv $out/bin/lzbt{-systemd,}
> +    fi

So we move lzbt->systemd to lzbt, then move lzbt to lzbt-unwrapped, then wrap lzbt-unwrapped?

I still don't understand, why we need the middle step.

mainProgram seems to be wrong to me.
