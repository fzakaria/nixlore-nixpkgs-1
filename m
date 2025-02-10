From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 07:42:25 +0000
Message-ID: <378937.rc1948529663@nixpkgs.nixlore.dev>
In-Reply-To: <378937.patch.0cebbcb02b3d@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev> <378937.patch.0cebbcb02b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#discussion_r1948529663
X-GitHub-Login: wolfgangwalther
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

We should try to add a *liiitttle* bit more detail about why we need to do that.

Are those broken symlinks introduced because of the `rm`s in `postConfigure` or `postBuild`? Is there something else behind the scenes from `npm` that introduces them? Something else entirely?
