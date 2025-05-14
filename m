From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: remove mold on darwin by default
Date: Wed, 14 May 2025 18:13:41 +0000
Message-ID: <407087.rc2089490714@nixpkgs.nixlore.dev>
In-Reply-To: <407087.patch.8ddb97b75af6@nixpkgs.nixlore.dev>
References: <407087@nixpkgs.nixlore.dev> <407087.patch.8ddb97b75af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407087#discussion_r2089490714
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -67,12 +69,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            lib.makeBinPath (
> +              [
> +                cargo
> +                gcc
> +              ]
> +              ++ lib.optional withMold mold
> +              ++ [ rustc ]
> +            )

1. I don't think `rustc` needs to be in its own list, just to avoid a rebuild
2. IMO we don't need `withMold` since the condition already covers all the platforms that `mold` works on
3. Maybe add a comment that `mold` is the [default linker](https://github.com/evcxr/evcxr/blob/b1e3f75e18dd1dd4d4f3b51b97d1014b41997a12/evcxr/src/eval_context.rs#L109-L111) for non-darwin

```suggestion
            lib.makeBinPath (
              [
                cargo
                gcc
                rustc
              ]
              ++ lib.optional (stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin) mold
            )
```
