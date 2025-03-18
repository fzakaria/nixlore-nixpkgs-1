From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: write a doc comment
Date: Tue, 18 Mar 2025 22:03:54 +0000
Message-ID: <391079.rc2002093680@nixpkgs.nixlore.dev>
In-Reply-To: <391079.patch.8215ed02154c@nixpkgs.nixlore.dev>
References: <391079@nixpkgs.nixlore.dev> <391079.patch.8215ed02154c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391079#discussion_r2002093680
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
> @@ -1,15 +1,40 @@
> [...]
> +  closureInfo :: [Path] -> Derivation
> +  ```
> +
> +  # Examples
> +  :::{.example}
> +  ## `pkgs.closureInfo` usage example
> +  ```
> +  pkgs.closureInfo [ pkgs.hello pkgs.bc pkgs.dwarf2json ]

howdy, there is a chance I'm holding it wrong, but I can't get this example to evaluate.
```
error: expected a set but found a list: [ «thunk» «thunk» «thunk» ]
```
regardless of if I try just evaluating it, or `:b`'ing it.

looking at closure-info.nix, I think it should be `pkgs.closureInfo { rootPaths = [ pkgs.hello pkgs.bc pkgs.dwarf2json ]; }` since it's expecting an attrSet with rootPaths
