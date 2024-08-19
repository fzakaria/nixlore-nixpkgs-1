From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:29:34 +0000
Message-ID: <335579.rc1721978177@nixpkgs.nixlore.dev>
In-Reply-To: <335579.rc1721964345@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.rc1721964345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721978177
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

Bash filename expansions are sorted alphabetically.
https://www.gnu.org/software/bash/manual/html_node/Filename-Expansion.html#:~:text=If%20one%20of%20these%20characters%20appears,matching%20the%20pattern

This is locale dependent (not an issue in Nix sandbox) but not affected by inode order.
