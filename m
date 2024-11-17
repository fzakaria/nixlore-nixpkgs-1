From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Sun, 17 Nov 2024 17:05:08 +0000
Message-ID: <356585.rc1845535783@nixpkgs.nixlore.dev>
In-Reply-To: <356585.patch.6daf697f8f5f@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev> <356585.patch.6daf697f8f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#discussion_r1845535783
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

If I understand gnu-sed's man page correctly, you should be able to do something like this:

```suggestion
                # Make sed place temporary file in TMPDIR instead of potentially in
                # /nix/store, which results in sandbox failures on Darwin
                # (see: https://github.com/NixOS/nixpkgs/issues/343576).
                sed --in-place="$TMPDIR/*.sed" -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
```

i.e. you can redirect sed's temporary file to a different folder.

(I did not test this myself, yet)
