From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 07:45:51 +0000
Message-ID: <390602.rc2007025010@nixpkgs.nixlore.dev>
In-Reply-To: <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2007025010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -61,26 +61,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      install -vDm 644 libjbig/*.h -t "$out/include/"
> +      install -vDm 755 pbmtools/{jbgtopbm{,85},pbmtojbg{,85}} -t "$out/bin/"
> +      install -vDm 644 pbmtools/*.1* -t "$out/share/man/man1/"
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      install -vDm 644 libjbig/libjbig*.a -t "$out/lib/"
> +    ''
> +    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''

Same remark as @GaetanLepage here

```suggestion
    + lib.optionalString stdenv.hostPlatform.isLinux ''
```
