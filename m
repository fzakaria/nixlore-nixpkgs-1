From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 18:49:41 +0000
Message-ID: <378937.rc1949699597@nixpkgs.nixlore.dev>
In-Reply-To: <378937.rc1948529663@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev> <378937.rc1948529663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#discussion_r1949699597
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -64,6 +69,11 @@ buildNpmPackage rec {
>      shopt -u globstar
>    '';
>  
> +  postInstall = ''
> +    # Clean up broken symlinks.
> +    find "$out"/lib/node_modules/ -xtype l -delete

This seems like an excessive nit to block on, considering the package _does not build right now_.
