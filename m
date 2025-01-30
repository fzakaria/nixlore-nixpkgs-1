From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 30 Jan 2025 21:21:50 +0000
Message-ID: <359496.rc1936314011@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1936314011
X-GitHub-Login: sarahec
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

```suggestion
```

If there's a problem with the dependencies, they need to be fixed in those packages.
