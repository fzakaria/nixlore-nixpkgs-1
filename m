From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 03:14:44 +0000
Message-ID: <397604.rc2051623979@nixpkgs.nixlore.dev>
In-Reply-To: <397604.rc2051472569@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev> <397604.rc2051472569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#discussion_r2051623979
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -215,8 +215,8 @@ addFlags() {
>          reenableGlob=1
>      fi
>      set -o noglob
> -    # shellcheck disable=SC2086
> -    before=($1) after=($2)
> +    eval "before=($1)"
> +    eval "after=($2)"

I have added new tests that I am trying to make pass.

```bash
    --append-flags "-foo -bar" \
    --add-flags "-x -y -z" \
    --add-flags -abc \
    --add-flags "-g *.txt" \
    --add-flags '-g "*.txt *.lua $HOME"
    $HOME' \
    --add-flags "--cmd 'lua testvar = true'" \
    --add-flags "--cmd 'lua print(true)'" \
    --add-flags "--cmd 'lua print(\"hello\")'" \
    --add-flags '--cmd "lua print('\''hello'\'')"' \
    --add-flags '--cmd "lua print('\''$HOME'\'')"' \
    --add-flags '-g "*.txt
    *.lua $HOME"
    $HOME'
```

Yours fails on

```bash
    --add-flags '-g "*.txt
    *.lua $HOME"
    $HOME'
```

same as my new one does. It fails on the double quoted string not being able to see its match across the newline in xargs.

You have convinced me that eval is not needed, thank goodness.

But it still isnt quite there.
