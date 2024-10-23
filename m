From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Wed, 23 Oct 2024 13:18:41 +0000
Message-ID: <342933.rc1812745289@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1808072184@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1808072184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1812745289
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    rm -rf ./others
> +    cp -r ./* $out/share/rime-data

> IMHO, it is impossible to avoid file name collisions between schemas at distribution level. It has to be done by users by setting `rimeDataPkgs` to a desired **ordered** list.

It is possible, at least for `rime-ice`... The file name collision problem is caused by `rime-data` instead of `rime-ice`.

For example, in Arch Linux, instead of packaging a huge `rime-data` package, official rime data packages are packaged in a per-package manner.

`rime-ice` in AUR directly and indirectly depends on the following rime data packages:

1. `rime-bopomofo`
2. `rime-cangjie`
3. `rime-essay`
4. `rime-luna-pinyin`
5. `rime-prelude`
6. `rime-stroke`
7. `rime-terra-pinyin`

There is no file collision between all the Arch packages mentioned above. We have the file collision problem because `nixpkgs` packaged all official rime data packages into one big package `rime-data`, which includes `rime-double-pinyin` that conflicts with `rime-ice`.
