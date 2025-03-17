From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Mon, 17 Mar 2025 10:50:16 +0000
Message-ID: <390602.rc1998476296@nixpkgs.nixlore.dev>
In-Reply-To: <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.patch.c486c6f553d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r1998476296
X-GitHub-Login: drupol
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

There is some duplicated code here, I remember I saw somewhere in `nixpkgs` a way to abstract the file extension.
