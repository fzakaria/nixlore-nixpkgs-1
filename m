From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clever-tools: 3.8.3 -> 3.9.0
Date: Sat, 02 Nov 2024 17:49:31 +0000
Message-ID: <350990.rc1826609071@nixpkgs.nixlore.dev>
In-Reply-To: <350990.rc1826353329@nixpkgs.nixlore.dev>
References: <350990@nixpkgs.nixlore.dev> <350990.rc1826353329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350990#discussion_r1826609071
X-GitHub-Login: florian-sanders-cc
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

Oh I see, thanks a lot, I've applied the fix :+1:
