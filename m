From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 21:36:57 +0000
Message-ID: <328937.rc1687167654@nixpkgs.nixlore.dev>
In-Reply-To: <328937.rc1686402207@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev> <328937.rc1686402207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#discussion_r1687167654
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -32,12 +37,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        # if the user running vcpkg doesn’t own $out/share/vcpkg.
> +        makeWrapper "${git}/bin/git" "$out/libexec/vcpkg/git" \
> +          --add-flags -c --add-flags safe.directory="$out/share/vcpkg"
> +
>          makeWrapper "${vcpkg-tool}/bin/vcpkg" "$out/bin/vcpkg" \
> -          --set-default VCPKG_ROOT "$out/share/vcpkg"
> +          --set-default VCPKG_ROOT "$out/share/vcpkg" \
> +          --prefix PATH : "$out/libexec/git"

I thought `--prefix` would put it first in path, overriding any other version of git that could be found in the existing environment?

In any case, I suppose `--set` would require putting the rest of the tooling that `vcpkg` depends on here? Maybe except for the tools in `vcpkg-tool`?
