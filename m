From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Mon, 27 May 2024 02:34:49 +0000
Message-ID: <314888.rc1615411051@nixpkgs.nixlore.dev>
In-Reply-To: <314888.patch.e97220ecf1e8@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev> <314888.patch.e97220ecf1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#discussion_r1615411051
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1492,7 +1545,14 @@ installCheckPhase() {
>          flagsArray+=( ${installCheckTarget:-installcheck} )
>  
>          echoCmd 'installcheck flags' "${flagsArray[@]}"
> -        make ${makefile:+-f $makefile} "${flagsArray[@]}"
> +        if [[ -n "$enableParallelChecking" ]]; then
> +            runInJobserver \
> +                make ---- \
> +                -j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES} ---- \

```suggestion
                -j${NIX_BUILD_CORES} ---- \
```
multiple places
