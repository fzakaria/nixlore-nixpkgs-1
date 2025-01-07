From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 23:17:46 +0000
Message-ID: <279676.rc1906147921@nixpkgs.nixlore.dev>
In-Reply-To: <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906147921
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
> @@ -42,15 +53,28 @@ stdenv.mkDerivation {
> [...]
>      updateScript = unstableGitUpdater { shallowClone = false; };
> +    tests = {
> +      simple = runCommand "rc-test" { } ''
> +        ${rc-9front}/bin/rc -c 'nl=`{echo} && \
> +          res=`$nl{for(i in `{seq 1 10}) echo $i} && \
> +          echo -n $res' >$out
> +        [ "$(wc -l $out | ${nawk}/bin/nawk '{ print $1 }' )" = 10 ]
> +        [ "$(${nawk}/bin/nawk '{ a=a+$1 } END{ print a }' < $out)" = "$((10+9+8+7+6+5+4+3+2+1))" ]

```suggestion
        [ "$(${lib.getExe nawk} '{ a=a+$1 } END{ print a }' < $out)" = "$((10+9+8+7+6+5+4+3+2+1))" ]
```
