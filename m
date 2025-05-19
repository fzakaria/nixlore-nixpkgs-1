From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: add zsh completion
Date: Mon, 19 May 2025 16:40:52 +0000
Message-ID: <408749.rc2096127239@nixpkgs.nixlore.dev>
In-Reply-To: <408749.patch.0200335e0871@nixpkgs.nixlore.dev>
References: <408749@nixpkgs.nixlore.dev> <408749.patch.0200335e0871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408749#discussion_r2096127239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -74,11 +74,12 @@ buildNpmPackage rec {
>      shopt -u globstar
>    '';
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Not all of it
