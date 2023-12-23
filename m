From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 904-beta-c -> 9.5.1
Date: Sat, 23 Dec 2023 08:23:49 +0000
Message-ID: <276087.rc1435529710@nixpkgs.nixlore.dev>
In-Reply-To: <276087.rc1435326323@nixpkgs.nixlore.dev>
References: <276087@nixpkgs.nixlore.dev> <276087.rc1435326323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276087#discussion_r1435529710
X-GitHub-Login: axelf4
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

Fixed!
