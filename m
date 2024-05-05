From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/by-name: Fix some unstableGitUpdater users
Date: Sun, 05 May 2024 10:53:07 +0000
Message-ID: <309129.rc1590277580@nixpkgs.nixlore.dev>
In-Reply-To: <309129.rc1590184127@nixpkgs.nixlore.dev>
References: <309129@nixpkgs.nixlore.dev> <309129.rc1590184127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309129#discussion_r1590277580
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
> @@ -47,7 +47,9 @@ stdenv.mkDerivation rec {
>      (lib.mesonBool "examples" (!stdenv.isDarwin))
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    tagPrefix = "alpha";

Counter point: This is a fork of https://github.com/andlabs/libui, where the tags originate from. We have packaged that one by using the numerical part of the version, without accounting for any alpha-ness (I disagree with the way the alpha was working into that version, but w/e):

https://github.com/NixOS/nixpkgs/blob/e9be42459999a253a9f92559b1f5b72e1b44c13d/pkgs/development/libraries/libui/default.nix#L9-L15

Can hardcode zero if you think that makes more sense here. Neither of those packages has a maintainer, otherwise I'd ask for their opinion.
