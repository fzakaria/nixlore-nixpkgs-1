From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript-go: 0-unstable-2025-06-09 -> 0-unstable-2025-06-26 by refined updateScript
Date: Fri, 27 Jun 2025 08:38:05 +0000
Message-ID: <420100.rc2171234841@nixpkgs.nixlore.dev>
In-Reply-To: <420100.rc2170693160@nixpkgs.nixlore.dev>
References: <420100@nixpkgs.nixlore.dev> <420100.rc2170693160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420100#discussion_r2171234841
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -41,7 +43,13 @@ buildGoModule {
> [...]
>  
>    passthru = {
> -    updateScript = unstableGitUpdater { };
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (unstableGitUpdater { })
> +      (nix-update-script {
> +        # Updating `vendorHash`
> +        extraArgs = [ "--version=skip" ];

Thanks for your helpful review! I didn't realize how useful `--version=branch` would be.
Your suggestion really simplified my code.

Updated in https://github.com/NixOS/nixpkgs/compare/7f7965deae7944522855ce019cab85c076e633a0..b484f27c3747860766a168e4cd24f87e5b17d477
