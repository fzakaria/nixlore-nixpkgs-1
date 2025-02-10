From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: on darwin, move app bundle into Applications folder and add wrapper at bin/ut1999 so `nix run` can start the app
Date: Mon, 10 Feb 2025 15:57:56 +0000
Message-ID: <380727.rc1949391864@nixpkgs.nixlore.dev>
In-Reply-To: <380727.rc1949382334@nixpkgs.nixlore.dev>
References: <380727@nixpkgs.nixlore.dev> <380727.rc1949382334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380727#discussion_r1949391864
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -91,23 +92,32 @@ stdenv.mkDerivation {
> [...]
>      ''
>        runHook preInstall
> -      mkdir -p $out
> +      mkdir -p $out/bin
>      ''
>      + lib.optionalString (stdenv.hostPlatform.isLinux) ''
> -      mkdir -p $out/bin
> +      cp -r "./*" $out

Oh yeah, moving it out of the nix expression, it should have lost the quotes. Thanks!
