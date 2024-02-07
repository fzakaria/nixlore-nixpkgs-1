From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 19:50:23 +0000
Message-ID: <279789.rc1482004953@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482004953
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

I'd prefer if this assumed the synopsis on line 9, rather than allowing a default:
```suggestion
  repo="$1"
  shift
```

The checks on line 65 will take care of verifying that `$1` points to a directory.
