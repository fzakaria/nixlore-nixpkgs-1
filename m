From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Mon, 18 Nov 2024 17:44:35 +0000
Message-ID: <356585.rc1847010022@nixpkgs.nixlore.dev>
In-Reply-To: <356585.rc1846004083@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev> <356585.rc1846004083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#discussion_r1847010022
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

> the tmpdir will get removed on exit:
>
> ```
> nix-build -E '(import <nixpkgs>{}).runCommand "t" {} "tmp=$(mktemp); touch $tmp; echo $tmp"' 
> ```
Are you sure that's the case with the sandbox disabled, too? I am not - I don't know.
