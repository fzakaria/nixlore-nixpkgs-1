From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: further simplify checkPhase
Date: Fri, 18 Oct 2024 23:11:35 +0000
Message-ID: <349554.rc1807085361@nixpkgs.nixlore.dev>
In-Reply-To: <349554.rc1806675869@nixpkgs.nixlore.dev>
References: <349554@nixpkgs.nixlore.dev> <349554.rc1806675869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349554#discussion_r1807085361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -141,17 +141,14 @@ in buildNpmPackage rec {
> [...]
> -      HOME=$(mktemp -d)
> -      cargoCheckType=release
> -      cargoCheckHook
> -    )
> +  preCheck = ''
> +    pushd ${cargoRoot}
> +    cargoCheckType=release
> +    HOME=$(mktemp -d)

I don't think that is an issue. We do that in python-packages all the time and I don't know of any issues because of it.
