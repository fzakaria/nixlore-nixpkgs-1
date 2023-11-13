From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Mon, 13 Nov 2023 15:54:57 +0000
Message-ID: <266900.rc1391309663@nixpkgs.nixlore.dev>
In-Reply-To: <266900.rc1390481577@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.rc1390481577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1391309663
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

I've pushed a new verison of the package, that now reads the unicode data files from the `unicode-emoji` nix packge, instead of getting them using fetchurl. Hopefully that resolves any license problems.
