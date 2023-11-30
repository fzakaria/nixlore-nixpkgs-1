From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Thu, 30 Nov 2023 16:30:26 +0000
Message-ID: <265937.rc1410932223@nixpkgs.nixlore.dev>
In-Reply-To: <265937.rc1410907153@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.rc1410907153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1410932223
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -16,29 +16,27 @@ rustPlatform.buildRustPackage {
> [...]
>    preBuild = ''
>      justFlagsArray+=(
>        PREFIX=${builtins.placeholder "out"}
>        MANIFEST_OPTS="--frozen --locked --profile=release"
> -      INSTALL_OPTS=--no-track
> +      INSTALL_OPTS="--no-track"
>      )
>    '';

This is surprising, spaces should have worked in `justFlags` I imagine (unless the hook is doing something horrible wrong or someething).

Anyway, I don't have a strong preference of having all in `justFlagsArray` or a mix of `justFlags` and `justFlagsArray`, but I definitely think we need a comment here at least explaining why we are not using `justFlags` here.
