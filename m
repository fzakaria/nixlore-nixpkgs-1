From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for native FreeBSD
Date: Sat, 18 May 2024 00:56:21 +0000
Message-ID: <311779.rc1605633291@nixpkgs.nixlore.dev>
In-Reply-To: <311779.rc1601188718@nixpkgs.nixlore.dev>
References: <311779@nixpkgs.nixlore.dev> <311779.rc1601188718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311779#discussion_r1605633291
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -116,7 +122,13 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      ''test cases/osx/7 bitcode''
> -  ])
> +  ] ++ lib.optionals stdenv.isFreeBSD [
> +    # pch doesn't work quite right on FreeBSD, I think
> +    ''test cases/common/13 pch''
> +    # tests hardcode lib instead of libdata, which FreeBSD uses
> +    ''test cases/common/44 pkgconfig-gen''
> +    ''test cases/common/230 external project''

Interestingly enough, applying the patch patch suggestion you had above fixes this outright. Very good call!
