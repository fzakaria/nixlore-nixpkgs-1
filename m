From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 03:27:27 +0000
Message-ID: <279789.rc1482368961@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1482004953@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1482004953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482368961
X-GitHub-Login: nazarewk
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

counting arguments definitely does not make sense in here as the search can have arbitrary number of arguments depending on the specific device. I actually expected `PG278Q` to be enough for mine, but it turns out there are over 10 flavors right now (used to be ~4 when I originally written the script)
