From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 22:19:59 +0000
Message-ID: <332612.rc1717610575@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717610575
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -45,7 +43,9 @@ installManPage() {
>          else
>              outRoot=${!outputMan:?}
>          fi
> -        install -Dm644 -T "$path" "${outRoot}/share/man/man$suffix/$basename" || return
> +        local outPath="${outRoot}/share/man/man$suffix/$basename"
> +        install -Dm644 -T "$path" "$outPath" || \
> +            { nixErrorLog "${FUNCNAME[0]}:" "install $path to $outPath failed"; return 1; }

Curious why not the following:
```suggestion
        if ! install -Dm644 -T "$path" "$outPath"; then
            nixErrorLog "${FUNCNAME[0]}: install $path to $outPath failed"
            return 1
        fi
            
```

Alternatively, let the `install` tool output its errors: https://git.savannah.gnu.org/cgit/coreutils.git/tree/src/install.c shows that it's got substantial error logging.
