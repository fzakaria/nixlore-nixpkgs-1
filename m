From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: further simplify checkPhase
Date: Fri, 18 Oct 2024 15:20:29 +0000
Message-ID: <349554.rc1806675869@nixpkgs.nixlore.dev>
In-Reply-To: <349554.patch.e89fc9caf5e7@nixpkgs.nixlore.dev>
References: <349554@nixpkgs.nixlore.dev> <349554.patch.e89fc9caf5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349554#discussion_r1806675869
X-GitHub-Login: amarshall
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

From my commit message:

> Still run in a subshell to avoid polluting `HOME` to the rest of the build. 

Thoughts?
