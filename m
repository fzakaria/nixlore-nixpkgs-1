From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Mon, 18 Nov 2024 07:25:52 +0000
Message-ID: <356585.rc1846004083@nixpkgs.nixlore.dev>
In-Reply-To: <356585.patch.6daf697f8f5f@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev> <356585.patch.6daf697f8f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#discussion_r1846004083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -126,7 +126,13 @@ patchShebangs() {
> [...]
> -                sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
> +                # Don't use sed -i to avoid creating temp files directly under
> +                # /nix/store, which results in sandbox failures on Darwin
> +                # (see: https://github.com/NixOS/nixpkgs/issues/343576).
> +                tmpPath=$(mktemp)
> +                sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpPath"
> +                chmod --reference="$f" "$tmpPath"
> +                mv "$tmpPath" "$f"

How about something like this instead?

```suggestion
                local buffer="$(sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f")"
                echo "$buffer" > "$f"
```

This avoids creating the temporary file, doesn't need to clean it up (which the current code doesn't do), avoids the chmod/mv hackery.

If we could use moreutils' `sponge`, it would be much simpler. But I'm not sure whether that would be a problem for bootstrapping.
