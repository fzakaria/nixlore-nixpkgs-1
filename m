From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Thu, 30 Nov 2023 16:17:34 +0000
Message-ID: <265937.rc1410910401@nixpkgs.nixlore.dev>
In-Reply-To: <265937.rc1410907153@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.rc1410907153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1410910401
X-GitHub-Login: onemoresuza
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

~None. Gonna make a force-push with `justFlags` instead.~

Actually, `MANIFEST_OPTS` must be set here because of the spaces in it. Would it be preferable to set the other flags on `justFlags`?
