From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 16:58:09 +0000
Message-ID: <355271.rc1838464527@nixpkgs.nixlore.dev>
In-Reply-To: <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1838464527
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
> [...]
> +  */
> +  wrapWithWarn =
> +    msg: pkg:
> +    pkg
> +    // {
> +      drvPath = lib.warn msg pkg.drvPath;
> +    }
> +    // builtins.listToAttrs (

This reminds me of

https://github.com/NixOS/nix/blob/2e2198fd912a8725eabd96fc4530cc92401dafad/src/libexpr/primops/derivation.nix#L35

instead of adding a new default output here `pkgs.outputs or [ "out" ]` i would map over the existing list
`pkg.all` which is an empty list. 

Your current line assumes there must be some default output added called "out"
