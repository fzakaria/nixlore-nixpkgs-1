From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Add additional check dependencies
Date: Wed, 29 May 2024 08:41:46 +0000
Message-ID: <315543.rc1618471414@nixpkgs.nixlore.dev>
In-Reply-To: <315543.patch.665daed22baa@nixpkgs.nixlore.dev>
References: <315543@nixpkgs.nixlore.dev> <315543.patch.665daed22baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315543#discussion_r1618471414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -93,6 +95,11 @@ python3.pkgs.buildPythonApplication rec {
>      OpenAL
>      OpenGL
>      openldap
> +  ] ++ lib.optionals (stdenv.cc.isClang && !stdenv.isDarwin) [
> +    # https://github.com/mesonbuild/meson/blob/bd3f1b2/test%20cases/common/184%20openmp/meson.build

We should use the full hash in long term links.
