From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castor: 0.14.0 -> 0.17.1
Date: Sun, 04 Aug 2024 10:47:27 +0000
Message-ID: <332192.rc1703149217@nixpkgs.nixlore.dev>
In-Reply-To: <332192.rc1703139730@nixpkgs.nixlore.dev>
References: <332192@nixpkgs.nixlore.dev> <332192.rc1703139730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332192#discussion_r1703149217
X-GitHub-Login: piotrkwiecinski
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

Because otherwise I would get:
```
       > /nix/store/6a7qxqcm33y3lwr1v55hpp5hg7akja92-stdenv-linux/setup: line 176: /nix/store/01vv85bd1f64hshhvyj99bfjc9b5iz8j-castor-0.17.1/bin/castor: cannot execute: required file not found
       > /nix/store/6a7qxqcm33y3lwr1v55hpp5hg7akja92-stdenv-linux/setup: line 176: /nix/store/01vv85bd1f64hshhvyj99bfjc9b5iz8j-castor-0.17.1/bin/castor: cannot execute: required file not found
       > /nix/store/6a7qxqcm33y3lwr1v55hpp5hg7akja92-stdenv-linux/setup: line 176: /nix/store/01vv85bd1f64hshhvyj99bfjc9b5iz8j-castor-0.17.1/bin/castor: cannot execute: required file not found
       > installShellCompletion: error: installed shell completion file `/nix/store/01vv85bd1f64hshhvyj99bfjc9b5iz8j-castor-0.17.1/share/bash-completion/completions/castor.bash' does not exist or has zero size
```

Similar fix was done for phpactor in https://github.com/NixOS/nixpkgs/pull/326091
