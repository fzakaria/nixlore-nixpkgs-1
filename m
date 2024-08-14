From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 22:18:50 +0000
Message-ID: <332612.rc1717609831@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.bb5aa086d69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717609831
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -218,18 +216,44 @@ installShellCompletion() {
> [...]
>              install -Dm644 -T "$arg" "$outPath"
> -        fi || return
> +        fi || \
> +            { nixErrorLog "${FUNCNAME[0]}:" "install $arg to $outPath failed"; return 1; }
>  
>          if [ ! -s "$outPath" ]; then
> -            echo "installShellCompletion: error: installed shell completion file \`$outPath' does not exist or has zero size" >&2
> +            nixErrorLog "${FUNCNAME[0]}:" "installed shell completion file \`$outPath' does not exist or has zero size"

Curious why not just the following:
```suggestion
            nixErrorLog "${FUNCNAME[0]}: installed shell completion file \`$outPath' does not exist or has zero size"
```
