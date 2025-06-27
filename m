From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript-go: 0-unstable-2025-06-09 -> 0-unstable-2025-06-26 by refined updateScript
Date: Fri, 27 Jun 2025 03:43:55 +0000
Message-ID: <420100.rc2170693160@nixpkgs.nixlore.dev>
In-Reply-To: <420100.patch.b484f27c3747@nixpkgs.nixlore.dev>
References: <420100@nixpkgs.nixlore.dev> <420100.patch.b484f27c3747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420100#discussion_r2170693160
X-GitHub-Login: pbsds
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

maybe this works instead of unstableGitUpdater?
```suggestion
        extraArgs = [ "--version=branch" ];
```
