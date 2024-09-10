From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Tue, 10 Sep 2024 03:25:06 +0000
Message-ID: <335579.rc1751195178@nixpkgs.nixlore.dev>
In-Reply-To: <335579.rc1721964345@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.rc1721964345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1751195178
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1308,38 +1308,92 @@ unpackPhase() {
> [...]
> +                esac
> +                lines[n]=$p/$line
> +                n+=1
> +            done
> +            patchFiles+=( "${lines[@]::n}" )
> +        elif [[ -d $p ]]; then
> +            # NB nullglob is set in stdenv.
> +            patchFiles+=( "$p"/*.{patch,diff}{,.gz,.bz2,.xz,.lzma} )

you could sort it after the fact?
