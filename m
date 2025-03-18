From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Tue, 18 Mar 2025 05:57:59 +0000
Message-ID: <390602.rc2000264697@nixpkgs.nixlore.dev>
In-Reply-To: <390602.rc1998476296@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.rc1998476296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2000264697
X-GitHub-Login: emilazy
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

That hook does not rename any files and shouldn't be used unless necessary.
