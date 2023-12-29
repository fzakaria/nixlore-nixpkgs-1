From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repgrep: 0.14.3 -> 0.15.0
Date: Fri, 29 Dec 2023 05:06:17 +0000
Message-ID: <277424.rc1437989429@nixpkgs.nixlore.dev>
In-Reply-To: <277424.patch.68dcd5fe071d@nixpkgs.nixlore.dev>
References: <277424@nixpkgs.nixlore.dev> <277424.patch.68dcd5fe071d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277424#discussion_r1437989429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/repgrep/default.nix b/pkgs/tools/text/repgrep/default.nix
> @@ -32,8 +32,13 @@ rustPlatform.buildRustPackage rec {
>  
>      pushd "$(dirname "$(find -path '**/repgrep-stamp' | head -n 1)")"
>      installManPage rgr.1
> -    installShellCompletion rgr.{bash,fish} _rgr
>      popd
> +
> +    # As it can be seen here: https://github.com/acheronfail/repgrep/blob/0.15.0/.github/workflows/release.yml#L206, the completions are just the same as ripgrep

Could we instead use the ripgrep files to avoid the cross compilation issue?
