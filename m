From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Fri, 31 Jan 2025 11:24:06 +0000
Message-ID: <359496.rc1937078738@nixpkgs.nixlore.dev>
In-Reply-To: <359496.rc1936314011@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.rc1936314011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1937078738
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
> @@ -23,10 +24,20 @@ buildPythonPackage rec {
> [...]
> +      ''
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      ''
> +        substituteInPlace src/python/ttfautohint/memory.py \
> +          --replace-fail 'find_library("c")' '"${glibc}/lib/libc.so.6"'
> +      ''
> +    ];

This is the correct place to fix it, but the way it was fixed would always use glibc and not the libc of the current stdenv.

Should probably look something like this.

```suggestion
  postPatch = ''
    substituteInPlace src/python/ttfautohint/__init__.py \
      --replace-fail 'find_library("ttfautohint")' '"${lib.getLib ttfautohint}/lib/libttfautohint${stdenv.hostPlatform.extensions.sharedLibrary}"'
    substituteInPlace src/python/ttfautohint/memory.py \
      --replace-fail 'find_library("c")' '"${lib.getLib stdenv.cc.libc}/lib/libc${stdenv.hostPlatform.extensions.sharedLibrary}"'
  '';
```
