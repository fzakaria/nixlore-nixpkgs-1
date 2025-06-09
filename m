From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Mon, 09 Jun 2025 08:23:00 +0000
Message-ID: <412169.rc2135276387@nixpkgs.nixlore.dev>
In-Reply-To: <412169.patch.8faa0d4cabd8@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev> <412169.patch.8faa0d4cabd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#discussion_r2135276387
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -28,14 +28,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    postInstall = ''
> -    # not needed at runtime
> -    rm -r runtime/grammars/sources
> -
>      mkdir -p $out/lib
>      cp -r runtime $out/lib
> +    cp ${tree-sitter.withPlugins (_: tree-sitter.allGrammars)}/* $out/lib/runtime/grammars/

Probably best to use a symlink here to avoid duplicating the grammars in the store, ie.

```suggestion
    ln -s ${tree-sitter.withPlugins (_: tree-sitter.allGrammars)} $out/lib/runtime/grammars
```
