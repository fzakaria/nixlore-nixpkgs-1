From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rerun: init at 0.13.0
Date: Sun, 18 Feb 2024 00:20:57 +0000
Message-ID: <289150.rc1493493083@nixpkgs.nixlore.dev>
In-Reply-To: <289150.patch.135fd532b758@nixpkgs.nixlore.dev>
References: <289150@nixpkgs.nixlore.dev> <289150.patch.135fd532b758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289150#discussion_r1493493083
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    done < <(
> +      for o in $(getAllOutputNames) ; do
> +        find "''${!o}" -type f -and "(" -executable -or -iname '*.so' ")" -print0
> +      done
> +    )
> +
> +    unset _extraRunpaths
> +    unset _sep

Ideally, I'd figure out the minimal set of `--add-needed` required to defuse their `dlopen()`s and avoid enforcing the `--add-rpath`s. I'd rather do this in future PRs...
