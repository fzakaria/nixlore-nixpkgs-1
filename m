From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Tue, 18 Mar 2025 06:18:50 +0000
Message-ID: <390602.rc2000289392@nixpkgs.nixlore.dev>
In-Reply-To: <390602.rc1998476296@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.rc1998476296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2000289392
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -68,19 +75,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    ${lib.optionalString (stdenv.hostPlatform.isDarwin) ''
> +      install -vDm 755 libjbig/*.dylib.* -t "$out/lib/"
> +      for lib in libjbig.dylib libjbig85.dylib; do
> +        ln -sv "$lib.${finalAttrs.version}" "$out/lib/$lib"
> +        ln -sv "$out/lib/$lib.${finalAttrs.version}" "$out/lib/$lib.0"
> +      done
> +    ''}

> How it's going with the hook ?

Sorry for my mistake, I tested on my machine, and I think this hook doesn't work, it still got relative paths after fixup:
```shell
$ otool -D result/lib/libjbig.dylib.2.1
result/lib/libjbig.dylib.2.1:
@rpath/libjbig.dylib.2.1
```
