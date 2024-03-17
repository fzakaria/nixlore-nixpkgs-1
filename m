From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:19:34 +0000
Message-ID: <296581.rc1527465217@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.306fb57dd64c@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.306fb57dd64c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527465217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/autotools-abspath.sh b/pkgs/stdenv/freebsd/autotools-abspath.sh
> @@ -0,0 +1,11 @@
> [...]
> +
> +autotoolsAbspathHook() {
> +    if [ -z "$dontAutopatchAutotools" ]; then
> +        AUTOTOOLS_FILES="configure config.guess"
> +        for filename in $AUTOTOOLS_FILES; do
> +            find . -name $filename -exec \
> +                sed -e 's@/usr/bin/uname@uname@g' -i '{}' ';'
> +        done

I guess this list doesn't get much longer? And we should only sed files.

```suggestion
        find . \( -name 'configure' -o -name 'config.guess' \) -type f -exec \
            sed -e 's@/usr/bin/uname@uname@g' -i '{}' ';'
```
