From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: remove mold on darwin by default
Date: Thu, 15 May 2025 11:38:21 +0000
Message-ID: <407087.rc2090972236@nixpkgs.nixlore.dev>
In-Reply-To: <407087.rc2089490714@nixpkgs.nixlore.dev>
References: <407087@nixpkgs.nixlore.dev> <407087.rc2089490714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407087#discussion_r2090972236
X-GitHub-Login: dtomvan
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

> I don't think rustc needs to be in its own list, just to avoid a rebuild

Did that for my own sake, I was working on my laptop and I wanted to save battery. I'll shuffle it back, can test now.

> IMO we don't need withMold since the condition already covers all the platforms that mold works on

Yes, but what if you just don't want to use mold at all? Especially since it's the default and such, you'd then need to do `:linker ldd` or `:linker system` every time... I figured that it can't hurt to make it overridable, no?

> Maybe add a comment that mold is the [default linker](https://github.com/evcxr/evcxr/blob/b1e3f75e18dd1dd4d4f3b51b97d1014b41997a12/evcxr/src/eval_context.rs#L109-L111) for non-darwin

Seems fine with me!
