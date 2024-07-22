From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 21:53:17 +0000
Message-ID: <328937.rc1687179701@nixpkgs.nixlore.dev>
In-Reply-To: <328937.rc1686402207@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev> <328937.rc1686402207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#discussion_r1687179701
X-GitHub-Login: Jayman2000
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

> I thought `--prefix` would put it first in path, overriding any other version of git that could be found in the existing environment?

I believe that this is how it works. I tried making my `PATH` use a bogus version of Git, and vcpkg still worked fine. Here’s how I did it:

1. Create a folder named `fake-bin`.
2. Inside `fake-bin`, create a file named `git`. Put the following in that file:
    ```bash
    #!/usr/bin/env bash
    false
    ````
3. Run `chmod +x fake-bin/git`.
4. Run `export PATH="$PWD/fake-bin:$PATH`.
5. Make sure that the fake version of Git is being used. Run `git` and then run `echo $?` to make sure that you get exit status 1.
6. Try using the version of `vcpkg` from this pull request. You’ll see that it will handle a builtin-baseline fine.
