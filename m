From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:34:25 +0000
Message-ID: <335579.rc1721984874@nixpkgs.nixlore.dev>
In-Reply-To: <335579.rc1721964345@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.rc1721964345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721984874
X-GitHub-Login: emilazy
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

That might be painful for `nix develop`. We should probably set locale variables for that, I guess…

I’d consider this kind of thing another (weak) argument for requiring a `series` file.
