From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 904-beta-c -> 9.5.1
Date: Fri, 22 Dec 2023 20:10:27 +0000
Message-ID: <276087.rc1435326323@nixpkgs.nixlore.dev>
In-Reply-To: <276087.patch.1acd69a00837@nixpkgs.nixlore.dev>
References: <276087@nixpkgs.nixlore.dev> <276087.patch.1acd69a00837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276087#discussion_r1435326323
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -41,62 +37,38 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    patchShebangs .
> -
> -    j64x="${j64x}" jplatform="${jplatform}" ./build_all.sh
> -
> -    cp -v $SRCDIR/bin/${jplatform}/${j64x}/* "$JLIB/bin"
> -
> +    NIX_LDFLAGS="$NIX_LDFLAGS -lgmp" jplatform=${jplatform} j64x=${j64x} \

Move `NIX_LDFLAGS` outside:

```nix
env.NIX_LDFLAGS = "-lgmp";
```
