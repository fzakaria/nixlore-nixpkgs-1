From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Mon, 25 Nov 2024 16:24:42 +0000
Message-ID: <358883.rc1856909674@nixpkgs.nixlore.dev>
In-Reply-To: <358883.patch.a20bd2cca935@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev> <358883.patch.a20bd2cca935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#discussion_r1856909674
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

Not directly relevant for this PR but why are these deps propagatedBuildInputs?
