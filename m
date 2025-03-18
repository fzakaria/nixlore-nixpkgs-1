From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Tue, 18 Mar 2025 09:37:37 +0000
Message-ID: <390602.rc2000595347@nixpkgs.nixlore.dev>
In-Reply-To: <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2000595347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -68,19 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    done
> +    libExt="${if stdenv.hostPlatform.isDarwin then "dylib" else "so"}"
> +    install -vDm 755 libjbig/*.''${libExt}.* -t "$out/lib/"
> +
> +    if [ "$libExt" = "so" ]; then
> +      for libBase in libjbig libjbig85; do
> +        ln -sv "''${libBase}.''${libExt}.${finalAttrs.version}" "$out/lib/''${libBase}.''${libExt}"
> +        ln -sv "$out/lib/''${libBase}.''${libExt}.${finalAttrs.version}" "$out/lib/''${libBase}.''${libExt}.0"

```suggestion
    install -vDm 755 libjbig/*''${libExt}.* -t "$out/lib/"

    if [ "$libExt" = ".so" ]; then
      for libBase in libjbig libjbig85; do
        ln -sv "''${libBase}''${libExt}.${finalAttrs.version}" "$out/lib/''${libBase}''${libExt}"
        ln -sv "$out/lib/''${libBase}''${libExt}.${finalAttrs.version}" "$out/lib/''${libBase}''${libExt}.0"
```
