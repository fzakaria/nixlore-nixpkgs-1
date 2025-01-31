From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Fri, 31 Jan 2025 08:41:04 +0000
Message-ID: <359496.rc1936873793@nixpkgs.nixlore.dev>
In-Reply-To: <359496.rc1936315580@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.rc1936315580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1936873793
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
> @@ -23,10 +24,20 @@ buildPythonPackage rec {
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      ''
> +        substituteInPlace src/python/ttfautohint/memory.py \
> +          --replace-fail 'find_library("c")' '"${glibc}/lib/libc.so.6"'
> +      ''
> +    ];
>  
>    env.TTFAUTOHINTPY_BUNDLE_DLL = false;

I'm not the package maintainer, just patched the libc path, @jopejoe1 is the maintainer.
