From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castor: 0.14.0 -> 0.17.1
Date: Sun, 11 Aug 2024 19:37:59 +0000
Message-ID: <332192.rc1713045505@nixpkgs.nixlore.dev>
In-Reply-To: <332192.rc1703139730@nixpkgs.nixlore.dev>
References: <332192@nixpkgs.nixlore.dev> <332192.rc1703139730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332192#discussion_r1713045505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
> @@ -10,28 +9,23 @@
> [...]
> -
> -  vendorHash = "sha256-HfEjwlkozeuT4LDnYwiCu7T0spcf4GLhkd7Kc1VRnro=";
> +  vendorHash = "sha256-E2NMWuUQXQ96NbKrcFnFGlxWR0tkd56MXk1bCL0N/sE=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  postPatch = ''
> +    patchShebangs bin/castor

That PR is broken. `fixupPhase` does [quite a lot of stuff](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/fixup-phase.md) and when they override it like that, it will no longer happen. If it really needs to go to `fixupPhase`, it should be put it in `postFixup` hook.

But IMO, installing shell completions makes more sense in `installPhase`.

Alternately, if you want to avoid manual patching of shebangs, calling the interpreter explicitly will probably be even cleaner  `<(php $out/bin/castor completion bash)`
