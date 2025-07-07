From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: fix binary data corrupt after patching
Date: Mon, 07 Jul 2025 08:29:34 +0000
Message-ID: <423137.rc2189356887@nixpkgs.nixlore.dev>
In-Reply-To: <423137.patch.a1154d634851@nixpkgs.nixlore.dev>
References: <423137@nixpkgs.nixlore.dev> <423137.patch.a1154d634851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423137#discussion_r2189356887
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -151,14 +126,31 @@ patchShebangs() {
> [...]
> +                # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
> +                tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
> +                sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
> +
> +                # Make original file writable if it is read-only
> +                local restoreReadOnly
> +                if [[ ! -w "$f" ]]; then
> +                    chmod +w "$f"

Should this maybe also track executable-ness?
