From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 19:06:10 +0000
Message-ID: <378937.rc1949720565@nixpkgs.nixlore.dev>
In-Reply-To: <378937.rc1948529663@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev> <378937.rc1948529663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#discussion_r1949720565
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

Blindly removing broken symlinks is not going to cut it. If we're not sure why they are broken, then disabling the hook is the better choice to quickly unbreak the package - and then we can still look into the details later on.

But if we are sure this is the right thing to do, then we should just explain so.

See https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646337510.
