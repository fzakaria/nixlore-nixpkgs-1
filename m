From: "Tobix99" <Tobix99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 19:18:21 +0000
Message-ID: <378937.rc1949741238@nixpkgs.nixlore.dev>
In-Reply-To: <378937.rc1948529663@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev> <378937.rc1948529663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#discussion_r1949741238
X-GitHub-Login: Tobix99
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

Ok, I'll try to disable the hook 👍 ... but I'm not sure why there are these symlinks in the firstplace ... they all link two directories up, but they are in the `node_modules/@bitwarden` directory so they link to the tools which are in the "root" of the build ... maybe it's a webpack "thing" to place them in the `node_modules` folder after the build to make them available to other other stuff in the build chain ...
