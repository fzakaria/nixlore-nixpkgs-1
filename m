From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: 1.0.3 -> 1.0.4
Date: Mon, 03 Jun 2024 23:36:16 +0000
Message-ID: <315663.rc1625162101@nixpkgs.nixlore.dev>
In-Reply-To: <315663.rc1624786328@nixpkgs.nixlore.dev>
References: <315663@nixpkgs.nixlore.dev> <315663.rc1624786328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315663#discussion_r1625162101
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -45,27 +50,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    preCheck = ''
>      patchShebangs --build tests/*dir tests/*.sh
>      substituteInPlace tests/*.sh \
>        --replace " /tmp" " $TMPDIR" \
>        --replace " /var/tmp" " $TMPDIR"
> +    substituteInPlace tests/test-units.sh \
> +      --replace 'BINDIR="$1"' 'BINDIR=$(realpath "$1")' \
> +      --replace 'composefs-info' '$BINDIR/composefs-info'

I actually contributed a PR to fix this upstream, I could just replace it with a patch pending the next version.
