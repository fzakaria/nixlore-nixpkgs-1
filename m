From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Tue, 26 Nov 2024 07:59:41 +0000
Message-ID: <358883.rc1857990377@nixpkgs.nixlore.dev>
In-Reply-To: <358883.rc1856909674@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev> <358883.rc1856909674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#discussion_r1857990377
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
> @@ -66,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall =
>      let
>        wrapperArgs = ''
> -        --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
> +        --suffix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"

Only python deps need to be propagated and only for packages that other python packages might depend on. There are some other cases where propagating an exact version of some package is important but these are just runtime inputs.
