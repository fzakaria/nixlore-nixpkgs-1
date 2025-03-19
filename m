From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:52:40 +0000
Message-ID: <362414.rc2003260206@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003260206
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +        # Prefilter the files with grep for speed
> +        grep -rlZ /bin/ $out \
> +        | while IFS="" read -r -d "" path; do
> +          # If you add more replacements here, you must change the grep above!
> +          # Only files containing /bin/ are taken into account.
> +          sedVerbose "$path" \
> +            -e 's!/usr/bin/env python3!${python3}/bin/python!g'
> +        done

This is the work that `patch-shebangs.sh` does. https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh-invocation-examples

It will run automatically, provided you add `python` to your inputs appropriately... but you can also call it directly, and I think I like that better than this re-implementation.
