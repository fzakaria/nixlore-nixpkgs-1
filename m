From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.3 -> 9.4
Date: Sun, 19 Nov 2023 21:14:12 +0000
Message-ID: <264215.rc1398495358@nixpkgs.nixlore.dev>
In-Reply-To: <264215.patch.f2c11e562741@nixpkgs.nixlore.dev>
References: <264215@nixpkgs.nixlore.dev> <264215.patch.f2c11e562741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264215#discussion_r1398495358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -77,8 +77,6 @@ stdenv.mkDerivation rec {
>        echo "int main() { return 77; }" > gnulib-tests/test-getlogin.c
>      ''
>    ])) + (optionalString stdenv.isAarch64 ''
> -    sed '2i print "Skipping tail assert test"; exit 77' -i ./tests/tail-2/assert.sh
> -
>      # Sometimes fails: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-954462584
>      sed '2i echo Skipping cut huge range test && exit 77' -i ./tests/misc/cut-huge-range.sh

file was moved https://github.com/coreutils/coreutils/blob/15925d0e5b80467c354fe27cb1205d6b6e3da11d/tests%2Fcut%2Fcut-huge-range.sh so build fails

```suggestion
    sed '2i echo Skipping cut huge range test && exit 77' -i ./tests/cut/cut-huge-range.sh
```
