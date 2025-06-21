From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcld: 0.40.0 -> 0.41.0
Date: Sat, 21 Jun 2025 00:51:09 +0000
Message-ID: <418245.rc2159795674@nixpkgs.nixlore.dev>
In-Reply-To: <418245.patch.783eeabce0b3@nixpkgs.nixlore.dev>
References: <418245@nixpkgs.nixlore.dev> <418245.patch.783eeabce0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418245#discussion_r2159795674
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -4,25 +4,46 @@
> [...]
> +    # can delete '.git' afterwards and the 'src' should stay reproducible.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      # Replicate 'COMMIT' and 'DATE' variables from upstream's Makefile.
> +      git rev-parse --short=12 HEAD > $out/COMMIT
> +      git log -1 --format=%cd --date=iso-strict > $out/SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

```suggestion
      find "$out" -name .git -exec rm -rf '{}' '+'
```
