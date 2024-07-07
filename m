From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: fix docstubs linking target and add minor refactor WIP
Date: Sun, 07 Jul 2024 13:37:16 +0000
Message-ID: <324592.rc1667696464@nixpkgs.nixlore.dev>
In-Reply-To: <324592.patch.11a222e2cd55@nixpkgs.nixlore.dev>
References: <324592@nixpkgs.nixlore.dev> <324592.patch.11a222e2cd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324592#discussion_r1667696464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -98,14 +98,15 @@ buildNpmPackage rec {
> [...]
>      ln -s ${pyright-root}/node_modules ../../node_modules
>      chmod +w ../pyright-internal
>      ln -s ${pyright-internal}/node_modules ../pyright-internal/node_modules
>    '';
>  
>    postInstall = ''
> +    # unlink $out/lib/node_modules/basedpyright/dist/typeshed-fallback
> +    # ln -s ${pyright-docstubs} $out/lib/node_modules/basedpyright/dist/typeshed-fallback

```suggestion
    # unlink $out/lib/node_modules/basedpyright/dist/typeshed-fallback
    # ln -s ${pyright-docstubs} $out/lib/node_modules/basedpyright/dist/typeshed-fallback
```

Why not just remove those ?
