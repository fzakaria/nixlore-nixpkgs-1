From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Mon, 13 Nov 2023 15:45:02 +0000
Message-ID: <266900.rc1391294807@nixpkgs.nixlore.dev>
In-Reply-To: <266900.rc1390481577@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.rc1390481577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1391294807
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "--gcc.exe:musl-gcc"
> +    "--gcc.linkerexe:musl-gcc"
> +    "--passL:-static"
> +    "--maxLoopIterationsVM:1000000000"
> +  ];
> +  doCheck = true;
> +  EMOCLI_DATAFILE = fetchurl {
> +    url = "https://unicode.org/Public/emoji/15.1/emoji-test.txt";

This has left me a bit confused, since emocli doesn't ship with the unicode data files.
It reads the data files at compile-time, in order to obtain all the emoji symbols.

The resulting binary *does* include unicode characters, but surely it's not required to include the unicode license whenever I use a unicode character?
If that's the case, it becomes a hassle to spell my name, or the city I live in.

:man_shrugging: but including the license shouldn't be a problem anyway, regardless of whether it's necessary or not.

I couldn't find a way to add multiple licenses to the `meta` section of the emocli package, so I figured that I'd have to make the unicode data files a separate package.
Luckily, there already is the `unicode-emoji` package in nixpkgs! That package correctly lists the unicode license in the `meta` section. Using the existing package is cleaner anyways.

There is the small issue of nixpkg's `unicode-emoji` being at an older version, so it's missing a few emoji compared to before. But I'll just make a separate PR to update the `unicode-emoji` package, once this one is merged :slightly_smiling_face:
