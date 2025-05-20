From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Tue, 20 May 2025 10:47:22 +0000
Message-ID: <408590.rc2097642351@nixpkgs.nixlore.dev>
In-Reply-To: <408590.patch.f641798a1a79@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.patch.f641798a1a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2097642351
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hash =
> +      if stdenv.isDarwin then
> +        "sha256-mPvggPi8KbOCuLqHxxHPcvqSt3BGWVgsLlTIFU8mlsU="
> +      else
> +        "sha256-+6aibWImMvNe6GNP/JSos0QQJq8NZ7X4v+MwpC4BPFw=";
> +  };
> +

im pretty sure it would fail to build on linux/aarch64, so it would be good to build in support for arm64, with something like this.  I will later test if it builds on aarch64.
```
    url =
      if stdenv.isDarwin then
        "https://github.com/matham/ffpyplayer/releases/download/v${version}/ffpyplayer-${version}-cp313-cp313-macosx_10_13_universal2.whl"
      if stdenv.isAarch64 then
        "/link/to/arch64.whl"
      else
        "https://github.com/matham/ffpyplayer/releases/download/v${version}/ffpyplayer-${version}-cp313-cp313-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";

    hash =
      if stdenv.isDarwin then
        "sha256-mPvggPi8KbOCuLqHxxHPcvqSt3BGWVgsLlTIFU8mlsU="
      if stdenv.isAarch64 then
        "sha256-Foooooooooooooooooooooooooooooooooooooooo="

      else
        "sha256-+6aibWImMvNe6GNP/JSos0QQJq8NZ7X4v+MwpC4BPFw=";
  };
```
