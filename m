From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Tue, 18 Mar 2025 09:36:44 +0000
Message-ID: <390602.rc2000593815@nixpkgs.nixlore.dev>
In-Reply-To: <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2000593815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -68,19 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      install -vDm 644 pbmtools/*.1* -t "$out/share/man/man1/"
>  
> -    install -vDm 755 libjbig/*.so.* -t "$out/lib/"
> -    for lib in libjbig.so libjbig85.so; do
> -      ln -sv "$lib.${finalAttrs.version}" "$out/lib/$lib"
> -      ln -sv "$out/lib/$lib.${finalAttrs.version}" "$out/lib/$lib.0"
> -    done
> +    libExt="${if stdenv.hostPlatform.isDarwin then "dylib" else "so"}"

```suggestion
    libExt="${stdenv.hostPlatform.extensions.sharedLibrary}"
```
