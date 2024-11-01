From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clever-tools: 3.8.3 -> 3.9.0
Date: Fri, 01 Nov 2024 22:45:33 +0000
Message-ID: <350990.rc1826353329@nixpkgs.nixlore.dev>
In-Reply-To: <350990.patch.d8b13b8f8b61@nixpkgs.nixlore.dev>
References: <350990@nixpkgs.nixlore.dev> <350990.patch.d8b13b8f8b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350990#discussion_r1826353329
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -4,41 +4,47 @@
> [...]
> +    installShellFiles
> +    makeWrapper
> +  ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  installPhase = ''
> +    mkdir -p $out/bin $out/src
> +    cp build/clever.cjs $out/src/clever.cjs

To avoid potential collisions, this should be something like `$out/lib/clever-tools/clever.cjs` instead:
```suggestion
    mkdir -p $out/bin $out/src
    cp build/clever.cjs $out/lib/clever-tools/clever.cjs
```
