From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 03:07:47 +0000
Message-ID: <279789.rc1482359639@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1482004953@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1482004953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482359639
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,94 @@
> [...]
> +  fi
> +
> +  repo="${repo:-"$PWD"}"
> +
> +  if [[ -d "$1" ]]; then
> +    repo="$1"
> +    shift
> +  fi

Having two separate synopses, one which has to be detected by a hack (checking if the first argument is a directory) isn't ideal though. What if you call `linuxhw-edid-fetcher PG278Q 2014 >edid.bin`, and there happens to be a `PG278Q` directory in `$PWD`? It would do the wrong thing. Better to do something explicit, like

```bash
if [[ $# -eq 3 ]]; then
    do the directory thing
elif [[ $# -eq 2 ]]; then
    do the non-directory thing
else
    usage >&2
    exit 2
fi
```
