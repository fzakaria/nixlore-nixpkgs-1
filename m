From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Tue, 20 Aug 2024 08:21:36 +0000
Message-ID: <335579.rc1722895926@nixpkgs.nixlore.dev>
In-Reply-To: <335579.rc1721964345@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.rc1721964345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1722895926
X-GitHub-Login: tie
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

Just double checking that it is indeed locale-dependent.

- https://git.savannah.gnu.org/cgit/bash.git/tree/pathexp.c?id=142bbdd89e4d5bb62aea4469d1d2c24cf470afd8#n426
- https://git.savannah.gnu.org/cgit/bash.git/tree/lib/sh/stringvec.c?id=142bbdd89e4d5bb62aea4469d1d2c24cf470afd8#n170
