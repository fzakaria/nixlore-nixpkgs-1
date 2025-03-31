From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: re-enable tests
Date: Mon, 31 Mar 2025 11:04:05 +0000
Message-ID: <394642.rc2020843930@nixpkgs.nixlore.dev>
In-Reply-To: <394642.patch.1ccdc1273148@nixpkgs.nixlore.dev>
References: <394642@nixpkgs.nixlore.dev> <394642.patch.1ccdc1273148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394642#discussion_r2020843930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
> @@ -37,8 +38,7 @@ rustPlatform.buildRustPackage rec {
>        --zsh $releaseDir/build/lsd-*/out/_lsd
>    '';
>  
> -  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
> -  doCheck = false;
> +  nativeCheckInputs = [ git ];

Should use gitMinimal here to rescue dependencies
