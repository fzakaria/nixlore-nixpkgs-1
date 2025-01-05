From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Sun, 05 Jan 2025 21:25:25 +0000
Message-ID: <356585.rc1903342363@nixpkgs.nixlore.dev>
In-Reply-To: <356585.rc1846004083@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev> <356585.rc1846004083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#discussion_r1903342363
X-GitHub-Login: emilazy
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

I think putting it in a Bash string seems bad because it will behave wrongly in the presence of NUL bytes and so on. So this seems good enough.

I think that the temporary directory probably doesn’t get cleaned up in `nix develop` contexts, but that could be solved in future work.
