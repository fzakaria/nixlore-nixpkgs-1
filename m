From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: 1.46.8 -> 1.48.0
Date: Fri, 15 Nov 2024 03:35:03 +0000
Message-ID: <355575.rc1843145716@nixpkgs.nixlore.dev>
In-Reply-To: <355575.patch.d783bfad2b67@nixpkgs.nixlore.dev>
References: <355575@nixpkgs.nixlore.dev> <355575.patch.d783bfad2b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355575#discussion_r1843145716
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
> @@ -64,56 +54,44 @@ buildNpmPackage rec {
> [...]
>  
> -    mkdir -p $out/lib/node_modules/deltachat-desktop
> -    cp -r . $out/lib/node_modules/deltachat-desktop
> +    pnpm -w build:electron
>  
> -    awk '!/^#/ && NF' build/packageignore_list \
> -      | xargs -I {} sh -c "rm -rf $out/lib/node_modules/deltachat-desktop/{}" || true
> +    pnpm --filter=@deltachat-desktop/target-electron exec electron-builder -- \

Your arguments are ignored here because `pnpm` parses arguments differently.
You need to remove the `--`

```suggestion
    pnpm --filter=@deltachat-desktop/target-electron exec electron-builder \
```

This will resolve the error you are facing.

You will find the resulting directory structure in `./packages/target-electron/dist/linux-unpacked/`.
