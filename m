From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Sun, 21 Jul 2024 23:53:32 +0000
Message-ID: <328937.rc1685837656@nixpkgs.nixlore.dev>
In-Reply-To: <328937.rc1685814903@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev> <328937.rc1685814903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#discussion_r1685837656
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -32,12 +37,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>        ${lib.optionalString doWrap ''
> +        # If you use a builtin-baseline in a vcpkg.json file, then vcpkg will
> +        # try to run “git show” on $out/share/vcpkg. By default, Git will fail
> +        # if a Git repo isn’t owned by the current user. We create a wrapper
> +        # for git here to make sure that the “git show” command succeeds, even
> +        # if the user running vcpkg doesn’t own $out/share/vcpkg.
> +        makeWrapper "${git}/bin/git" "$out/libexec/vcpkg/git" \
> +          --add-flags -c --add-flags safe.director="$out/share/vcpkg"

Fixed.
