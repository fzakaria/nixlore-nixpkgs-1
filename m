From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 15 Aug 2024 00:53:37 +0000
Message-ID: <332612.rc1717688091@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1717610575@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1717610575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717688091
X-GitHub-Login: AndersonTorres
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

Good.
