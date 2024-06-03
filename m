From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: 1.0.3 -> 1.0.4
Date: Mon, 03 Jun 2024 17:02:09 +0000
Message-ID: <315663.rc1624785899@nixpkgs.nixlore.dev>
In-Reply-To: <315663.patch.04a44862c426@nixpkgs.nixlore.dev>
References: <315663@nixpkgs.nixlore.dev> <315663.patch.04a44862c426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315663#discussion_r1624785899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -45,27 +50,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    substituteInPlace tests/test-units.sh \
> +      --replace 'BINDIR="$1"' 'BINDIR=$(realpath "$1")' \
> +      --replace 'composefs-info' '$BINDIR/composefs-info'
> +  '';
> +
> +  postFixup = lib.optionalString (!installExperimentalTools) ''
> +    rm $out/share/man/man5/composefs-dump.*
> +    rmdir --ignore-fail-on-non-empty $out/share/man/man5

```suggestion
    rm -r $out/share/man/man5
```
