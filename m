From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 11:32:06 +0000
Message-ID: <328937.rc1686402207@nixpkgs.nixlore.dev>
In-Reply-To: <328937.patch.79e11b3ca110@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev> <328937.patch.79e11b3ca110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#discussion_r1686402207
X-GitHub-Login: Guekka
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

Using `--prefix` means the user can use their own `git`, which would remove this change and likely break this feature. Shouldn't we use `--set`?
